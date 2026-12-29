import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/usecases/change_password.dart';
import '../providers/auth_providers.dart';

class ChangePasswordNotifier extends AsyncNotifier<void> {

  @override
  Future<void> build() async {}

  Future<void> changePassword(
      String oldPassword,
      String newPassword,
      ) async {

    state = const AsyncLoading();

    final changePassword = ref.read(changePasswordUseCaseProvider);

    final result = await changePassword(
      ChangePasswordParams(
        oldPassword: oldPassword,
        newPassword: newPassword,
      ),
    );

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