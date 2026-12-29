import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/features/auth/data/repositoriesImpl/auth_repository_impl.dart';
import 'package:reestaurant_app/features/auth/domain/entities/user.dart';
import 'package:reestaurant_app/features/auth/domain/repositories/authRepository.dart';
import 'package:reestaurant_app/features/auth/domain/usecases/change_password.dart';
import 'package:reestaurant_app/features/auth/domain/usecases/get_current_user.dart';
import 'package:reestaurant_app/features/auth/domain/usecases/log_out.dart';
import 'package:reestaurant_app/features/auth/domain/usecases/sign_in.dart';
import 'package:reestaurant_app/features/auth/domain/usecases/sign_up.dart';

import '../../../../core/core_providers.dart';
import '../../data/datasources/auth_remote_data_source.dart';
import '../notifiers/auth_notifier.dart';
import '../notifiers/change_password_notifier.dart';

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  return AuthRemoteDataSourceImpl(
    secureStorage: ref.watch(secureStorageProvider),
  );
});
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(
    authRemoteDataSource: ref.watch(authRemoteDataSourceProvider),
    networkInfo: ref.watch(networkInfoProvider),
  );
});

// Auth UI
final authProvider = AsyncNotifierProvider<AuthNotifier, User?>(
  AuthNotifier.new,
);

// Sign In
final signInUseCaseProvider = Provider<SignIn>((ref) {
  return SignIn(ref.watch(authRepositoryProvider));
});

// Sign Up
final signUpUseCaseProvider = Provider<SignUp>((ref) {
  return SignUp(ref.watch(authRepositoryProvider));
});

// Log Out
final logOutUseCaseProvider = Provider<LogOut>((ref) {
  return LogOut(ref.watch(authRepositoryProvider));
});

// getCurrentUser
final getCurrentUserUseCaseProvider = Provider<GetCurrentUser>((ref) {
  return GetCurrentUser(ref.watch(authRepositoryProvider));
});

// changePassword
final changePasswordNotifier =
    AsyncNotifierProvider<ChangePasswordNotifier, void>(
      ChangePasswordNotifier.new,
    );
final changePasswordUseCaseProvider = Provider<ChangePassword>((ref) {
  return ChangePassword(ref.watch(authRepositoryProvider));
});
