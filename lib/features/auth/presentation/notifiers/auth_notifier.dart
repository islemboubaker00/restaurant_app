import 'package:reestaurant_app/core/utils/app_logger.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';

import '../../domain/entities/user.dart';
import '../../domain/usecases/sign_in.dart';
import '../../domain/usecases/sign_up.dart';
import '../providers/auth_providers.dart';

class AuthNotifier extends AsyncNotifier<User?> {
  @override
  Future<User?> build() async {
    return null;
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

  Future<void> login(String email, String password) async {
    logDebug("notifier before state");
    state = const AsyncLoading();
    logDebug("\nloading");
    final signIn = ref.read(signInUseCaseProvider);

    final result = await signIn(SignInParams(email: email, password: password));

    result.fold(
      (failure) {
        logDebug("\nerror");
        state = AsyncError(failure, StackTrace.current);
      },
      (user) {
        logDebug("\nselket");
        state = AsyncData(user);
      },
    );
  }

  Future<void> signUp(
    String name,
    String email,
    String phone,
    String password,
  ) async {
    state = const AsyncLoading();

    final signUp = ref.read(signUpUseCaseProvider);

    final result = await signUp(
      SignUpParams(name: name, email: email, phone: phone, password: password),
    );

    result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
      },
      (user) {
        state = AsyncData(user);
      },
    );
  }

  Future<void> logOut() async {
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
