import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/network/network_info.dart';
import 'package:reestaurant_app/features/reservation/data/datasources/reservation_remote_data_source.dart';
import 'package:reestaurant_app/features/reservation/domain/entities/reservation_entity.dart';
import 'package:reestaurant_app/features/reservation/domain/repositories/reservation_repository.dart';

import '../../domain/entities/reservation_status.dart';

class ReservationRepositoryImpl implements ReservationRepository{
  final NetworkInfo networkInfo;
  final ReservationRemoteDataSource reservationRemoteDataSource;

  ReservationRepositoryImpl({
    required this.networkInfo,
    required this.reservationRemoteDataSource
  });


  @override
  Future<Either<Failure, Reservation>> createReservation(
      int restaurantId,
      String phoneNumber,
      DateTime reservationDate,
      int peopleCount,
      ) async{
    if(await networkInfo.isConnected){
      try{
        final result = await reservationRemoteDataSource
            .createReservation(restaurantId, phoneNumber, reservationDate, peopleCount);
        return Right(result);
      }catch(e){
        return Left(ServerFailure("Problem accured in Repository"));
      }
    }else{
      return Left(NetworkFailure("Check Network"));
    }
  }

  @override
  Future<Either<Failure, void>> deleteReservation(int id) async{
    if(await networkInfo.isConnected){
      try{
        final result = await reservationRemoteDataSource.deleteReservation(id);
        return Right(result);
      }catch(e){
        return Left(ServerFailure("Problem accured in Repository"));
      }
    }else{
      return Left(NetworkFailure("Check Network"));
    }
  }

  @override
  Future<Either<Failure, List<Reservation>>> getAllReservations() async{
    if(await networkInfo.isConnected){
      try{
        final result = await reservationRemoteDataSource.getAllReservations();
        return Right(result);
      }catch(e){
        return Left(ServerFailure("Problem accured in Repository"));
      }
    }else{
      return Left(NetworkFailure("Check Network"));
    }
  }

  @override
  Future<Either<Failure, Reservation>> getReservation(int id) async{
    if(await networkInfo.isConnected){
      try{
        final result = await reservationRemoteDataSource.getReservation(id);
        return Right(result);
      }catch(e){
        return Left(ServerFailure("Problem accured in Repository"));
      }
    }else{
      return Left(NetworkFailure("Check Network"));
    }
  }

  @override
  Future<Either<Failure, Reservation>> updateReservation(
      int id,
      String phoneNumber,
      DateTime reservationDate,
      int peopleCount,) async{
    if(await networkInfo.isConnected){
      try{
        final result = await reservationRemoteDataSource.updateReservation(id, phoneNumber, reservationDate, peopleCount);
        return Right(result);
      }catch(e){
        return Left(ServerFailure("Problem accured in Repository"));
      }
    }else{
      return Left(NetworkFailure("Check Network"));
    }
  }

  @override
  Future<Either<Failure, Reservation>> updateReservationStatus(
      int id,
      ReservationStatus status
  ) async{
    if(await networkInfo.isConnected){
      try{
        final result = await reservationRemoteDataSource.updateReservationStatus(id, status);
        return Right(result);
      }catch(e){
        return Left(ServerFailure("Problem accured in Repository"));
      }
    }else{
      return Left(NetworkFailure("Check Network"));
    }
  }

}