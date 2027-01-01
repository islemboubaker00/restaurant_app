import '../../domain/entities/reservation_status.dart';
import '../../domain/usecases/update_reservation_status.dart';

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/features/reservation/domain/entities/reservation_entity.dart';
import 'package:reestaurant_app/features/reservation/domain/usecases/create_reservation.dart';
import 'package:reestaurant_app/features/reservation/domain/usecases/update_reservation.dart';
import 'package:reestaurant_app/features/reservation/presentation/providers/reservation_providers.dart';

import '../../domain/usecases/delete_reservation.dart';
import '../../domain/usecases/get_reservation.dart';

class ReservationNotifier extends AsyncNotifier<Reservation?> {
  @override
  FutureOr<Reservation?> build() {
    return null;
  }

  Future<void> createReservationUseCaseNotifier(
    int restaurantId,
    String phoneNumber,
    DateTime reservationDate,
    int peopleCount,
  ) async {
    state = const AsyncLoading();
    final createReservation = ref.read(createReservationUseCaseProvider);
    final result = await createReservation(
      CreateReservationParams(
        restaurantId: restaurantId,
        phoneNumber: phoneNumber,
        reservationDate: reservationDate,
        peopleCount: peopleCount,
      ),
    );
    result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
      },
      (reservation) {
        state = AsyncData(reservation);
      },
    );
  }

  Future<void> updateReservationUseCaseNotifier(
    int id,
    String phoneNumber,
    DateTime reservationDate,
    int peopleCount,
  ) async {
    state = const AsyncLoading();
    final updateReservation = ref.read(updateReservationUseCaseProvider);
    final result = await updateReservation(
      UpdateReservationParams(
        id: id,
        phoneNumber: phoneNumber,
        reservationDate: reservationDate,
        peopleCount: peopleCount,
      ),
    );
    result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
      },
      (reservation) {
        state = AsyncData(reservation);
      },
    );
  }

  Future<void> deleteReservationUseCaseNotifier(int id) async {
    state = const AsyncLoading();
    final deleteReservation = ref.read(deleteReservationUseCaseProvider);
    final result = await deleteReservation(DeleteReservationParams(id: id));
    result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
      },
      (_) {
        state = AsyncData(null);
      },
    );
  }

  Future<void> getReservationUseCaseNotifier(int id) async {
    state = const AsyncLoading();
    final getReservation = ref.read(getReservationUseCaseProvider);
    final result = await getReservation(GetReservationParams(id: id));
    result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
      },
      (reservation) {
        state = AsyncData(reservation);
      },
    );
  }

  Future<void> updateReservationStatusNotifier(
    int id,
    ReservationStatus status,
  ) async {
    state = const AsyncLoading();
    final updateStatus = ref.read(updateReservationStatusUseCaseProvider);
    final result = await updateStatus(
      UpdateReservationStatusParams(id: id, status: status),
    );
    result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
      },
      (reservation) {
        state = AsyncData(reservation);
      },
    );
  }
}
