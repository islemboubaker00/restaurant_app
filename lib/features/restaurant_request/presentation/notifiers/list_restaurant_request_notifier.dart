import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/auth/presentation/providers/auth_providers.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/entities/restaurant_request.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/entities/restaurant_request_status.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/usecases/update_restaurant_request_status.dart';
import 'package:reestaurant_app/features/restaurant_request/presentation/providers/restaurant_request_provider.dart';

/// The pending requests, for the admin.
class ListRestaurantRequestNotifier
    extends AsyncNotifier<List<RestaurantRequest>> {
  @override
  Future<List<RestaurantRequest>> build() async {
    // Reload when another user logs in.
    ref.watch(authProvider.select((auth) => auth.value?.id));
    final getRequests = ref.read(getPendingRestaurantRequestsProvider);

    final result = await getRequests(NoParams());

    return result.fold((failure) => throw failure, (requests) => requests);
  }

  /// Accepts or rejects a request and returns whether it worked.
  Future<bool> updateStatus(int id, RestaurantRequestStatus status) async {
    final updateStatus = ref.read(updateRestaurantRequestStatusProvider);

    final result = await updateStatus(
      UpdateRestaurantRequestStatusParams(id: id, status: status),
    );

    return result.fold((failure) => false, (_) {
      // The request is no longer pending: load the list again.
      ref.invalidateSelf();
      return true;
    });
  }
}
