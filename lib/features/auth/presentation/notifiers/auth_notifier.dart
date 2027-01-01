import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/core_providers.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';

import '../../../restaurant_request/domain/entities/restaurant_request_status.dart';
import '../../../restaurant_request/presentation/providers/restaurant_request_provider.dart';
import '../../domain/entities/role.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/sign_in.dart';
import '../../domain/usecases/sign_up.dart';
import '../providers/auth_providers.dart';

/// Holds the logged-in user, or null for a guest.
class AuthNotifier extends AsyncNotifier<User?> {
  static const _rememberMeKey = 'rememberMe';

  /// Saved on the phone, so we still know it after the app was closed.
  static const _requestPendingKey = 'requestPending';

  /// Set once the user logs in, signs up or logs out, so that a slow session
  /// restore can't overwrite it.
  bool _userActed = false;

  @override
  Future<User?> build() async {
    _userActed = false;
    try {
      return await _restoreSession();
    } catch (_) {
      // Storage is unavailable: continue as a guest.
      return null;
    }
  }

  /// Logs back in with the saved token when "Remember me" was checked.
  Future<User?> _restoreSession() async {
    final storage = ref.read(secureStorageProvider);
    final preferences = ref.read(sharedPreferencesProvider);
    final getCurrentUser = ref.read(getCurrentUserUseCaseProvider);

    if (await storage.getToken() == null) return null;
    if (_userActed) return state.value;
    if (preferences.getBool(_rememberMeKey) != true) {
      await storage.deleteToken();
      return null;
    }
    final result = await getCurrentUser(NoParams());
    if (_userActed) return state.value;
    final user = result.fold((_) => null, (user) => user);
    if (user == null) return null;

    // The request was accepted while the app was closed.
    final wasPending = preferences.getBool(_requestPendingKey) == true;
    if (wasPending && user.role == Role.RESTAURANT) {
      await _logOutAcceptedUser();
      return null;
    }
    _saveRequestPending(user);
    return user;
  }

  /// Remembers whether the user is waiting for an answer to their request.
  void _saveRequestPending(User user) {
    ref
        .read(sharedPreferencesProvider)
        .setBool(
          _requestPendingKey,
          user.restaurantRequest?.status == RestaurantRequestStatus.PENDING,
        );
  }

  /// Deletes the token and shows the banner on the sign in page.
  Future<void> _logOutAcceptedUser() async {
    await ref.read(logOutUseCaseProvider)(NoParams());
    ref.read(sharedPreferencesProvider).setBool(_requestPendingKey, false);
    // First become a guest: only guests can open the sign in page.
    state = const AsyncData(null);
    ref.read(requestAcceptedProvider.notifier).showBanner();
  }

  /// Reads the user again, to see if the admin answered their request.
  Future<void> checkRestaurantRequest() async {
    final oldUser = state.value;
    if (oldUser == null) return;

    final getCurrentUser = ref.read(getCurrentUserUseCaseProvider);
    final result = await getCurrentUser(NoParams());

    // The user logged out while we were waiting for the server.
    if (state.value != oldUser) return;

    final user = result.fold((_) => null, (user) => user);
    // No answer from the server: we try again next time.
    if (user == null) return;

    if (oldUser.role == Role.CUSTOMER && user.role == Role.RESTAURANT) {
      await _logOutAcceptedUser();
      return;
    }
    _saveRequestPending(user);
    state = AsyncData(user);
  }

  Future<void> getCurrentUserNotifier() async {
    state = const AsyncLoading();

    final getCurrentUser = ref.read(getCurrentUserUseCaseProvider);

    final result = await getCurrentUser(NoParams());

    result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
      },
      (user) {
        state = AsyncData(user);
      },
    );
  }

  Future<void> login(
    String email,
    String password, {
    bool rememberMe = true,
  }) async {
    _userActed = true;
    state = const AsyncLoading();
    final signIn = ref.read(signInUseCaseProvider);
    final preferences = ref.read(sharedPreferencesProvider);

    await preferences.setBool(_rememberMeKey, rememberMe);
    final result = await signIn(SignInParams(email: email, password: password));

    result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
      },
      (user) {
        _saveRequestPending(user);
        ref.read(requestAcceptedProvider.notifier).hideBanner();
        state = AsyncData(user);
      },
    );
  }

  /// Creates the account and returns whether it worked.
  ///
  /// Registering doesn't return a token, so the user still has to log in.
  Future<bool> signUp(
    String name,
    String email,
    String phone,
    String password,
  ) async {
    _userActed = true;
    state = const AsyncLoading();

    final signUp = ref.read(signUpUseCaseProvider);

    final result = await signUp(
      SignUpParams(name: name, email: email, phone: phone, password: password),
    );

    return result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
        return false;
      },
      (_) {
        state = const AsyncData(null);
        return true;
      },
    );
  }

  Future<void> logOut() async {
    _userActed = true;
    state = const AsyncLoading();

    final logOut = ref.read(logOutUseCaseProvider);

    final result = await logOut(NoParams());

    result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
      },
      (_) {
        state = const AsyncData(null);
      },
    );
  }
}
