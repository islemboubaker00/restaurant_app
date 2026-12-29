import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/reservation_entity.dart';
import '../providers/reservation_providers.dart';

class GetAllReservationsNotifier extends AsyncNotifier<List<Reservation>> {
  @override
  FutureOr<List<Reservation>> build() async {
    final getAllReservations = ref.read(getAllReservationsUseCaseProvider);
    final result = await getAllReservations(NoParams());
    return result.fold(
      (failure) {
        throw Exception(failure.toString());
      },
      (reservations) {
        return reservations;
      },
    );
  }
}
