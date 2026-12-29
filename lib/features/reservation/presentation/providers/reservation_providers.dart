import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/core_providers.dart';
import 'package:reestaurant_app/features/reservation/data/datasources/reservation_remote_data_source.dart';
import 'package:reestaurant_app/features/reservation/data/repositoriesImpl/reservation_repository_impl.dart';
import 'package:reestaurant_app/features/reservation/domain/entities/reservation_entity.dart';
import 'package:reestaurant_app/features/reservation/domain/repositories/reservation_repository.dart';
import 'package:reestaurant_app/features/reservation/domain/usecases/create_reservation.dart';
import 'package:reestaurant_app/features/reservation/domain/usecases/delete_reservation.dart';
import 'package:reestaurant_app/features/reservation/domain/usecases/get_all_reservations.dart';
import 'package:reestaurant_app/features/reservation/domain/usecases/get_reservation.dart';
import 'package:reestaurant_app/features/reservation/domain/usecases/update_reservation.dart';
import 'package:reestaurant_app/features/reservation/domain/usecases/update_reservation_status.dart';
import 'package:reestaurant_app/features/reservation/presentation/notifiers/get_all_reservations_notifier.dart';
import 'package:reestaurant_app/features/reservation/presentation/notifiers/reservation_notifier.dart';

final reservationProvider =
    AsyncNotifierProvider<ReservationNotifier, Reservation?>(
      ReservationNotifier.new,
    );
final listReservationProvider =
    AsyncNotifierProvider<GetAllReservationsNotifier, List<Reservation>>(
      GetAllReservationsNotifier.new,
    );
final reservationRemoteDataSourceProvider =
    Provider<ReservationRemoteDataSource>((ref) {
      return ReservationRemoteDataSourceImpl(
        secureStorage: ref.watch(secureStorageProvider),
      );
    });
final reservationRepositoryProvider = Provider<ReservationRepository>((ref) {
  return ReservationRepositoryImpl(
    networkInfo: ref.watch(networkInfoProvider),
    reservationRemoteDataSource: ref.watch(reservationRemoteDataSourceProvider),
  );
});
final createReservationUseCaseProvider = Provider<CreateReservation>((ref) {
  return CreateReservation(
    repository: ref.watch(reservationRepositoryProvider),
  );
});
final updateReservationUseCaseProvider = Provider<UpdateReservation>((ref) {
  return UpdateReservation(
    repository: ref.watch(reservationRepositoryProvider),
  );
});
final deleteReservationUseCaseProvider = Provider<DeleteReservation>((ref) {
  return DeleteReservation(
    repository: ref.watch(reservationRepositoryProvider),
  );
});
final getAllReservationsUseCaseProvider = Provider<GetAllReservation>((ref) {
  return GetAllReservation(
    repository: ref.watch(reservationRepositoryProvider),
  );
});
final getReservationUseCaseProvider = Provider<GetReservation>((ref) {
  return GetReservation(repository: ref.watch(reservationRepositoryProvider));
});
final updateReservationStatusUseCaseProvider =
    Provider<UpdateReservationStatus>((ref) {
      return UpdateReservationStatus(
        repository: ref.watch(reservationRepositoryProvider),
      );
    });
