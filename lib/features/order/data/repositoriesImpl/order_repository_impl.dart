import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/network/network_info.dart';
import 'package:reestaurant_app/features/order/data/models/order_item_model.dart';
import 'package:reestaurant_app/features/order/domain/entities/order_entity.dart';
import 'package:reestaurant_app/features/order/domain/entities/order_item.dart';
import 'package:reestaurant_app/features/order/domain/entities/order_status.dart';
import 'package:reestaurant_app/features/order/domain/repositories/order_repository.dart';

import '../datasources/order_remote_data_source.dart';

class OrderRepositoryImpl implements OrderRepository{
  final OrderRemoteDataSource orderRemoteDataSource;
  final NetworkInfo networkInfo;

  OrderRepositoryImpl({
    required this.orderRemoteDataSource,
    required this.networkInfo
  });

  @override
  Future<Either<Failure, OrderEntity>> createOrder(List<OrderItem> orderItems, int restaurantId, String description) async{
    if(await networkInfo.isConnected){
      try{
        final orderItemsModel = orderItems.map((orderItem)=> OrderItemModel.fromEntity(orderItem)).toList();
        final result = await orderRemoteDataSource.createOrder(orderItemsModel, restaurantId, description);
        return Right(result);
      }catch(e){
        return Left(ServerFailure(('Create Order Server Failure Repository ${e.toString()}')));
      }
    }else{
      return Left(NetworkFailure('Check Network (repository)'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteOrder(int orderId) async{
    if(await networkInfo.isConnected){
      try{
        final result = await orderRemoteDataSource.deleteOrder(orderId);
        return Right(result);
    }catch(e){
    return Left(ServerFailure(('Delete Order Server Failure Repository ${e.toString()}')));
    }
    }else{
    return Left(NetworkFailure('Check Network (repository)'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteOrderItem(int orderItemId) async{
    if(await networkInfo.isConnected){
      try{
        final result = await orderRemoteDataSource.deleteOrderItem(orderItemId);
        return Right(result);
    }catch(e){
    return Left(ServerFailure(('Delete OrderItem Server Failure Repository ${e.toString()}')));
    }
    }else{
    return Left(NetworkFailure('Check Network (repository)'));
    }
  }

  @override
  Future<Either<Failure, List<OrderEntity>>> getAllOrders() async{
    if(await networkInfo.isConnected){
      try{
        final result = await orderRemoteDataSource.getAllOrders();
        return Right(result);
    }catch(e){
    return Left(ServerFailure(('Get All Orders Server Failure Repository ${e.toString()}')));
    }
    }else{
    return Left(NetworkFailure('Check Network (repository)'));
    }
  }

  @override
  Future<Either<Failure, OrderEntity>> getOrderById(int orderId) async{
    if(await networkInfo.isConnected){
      try{
        final result = await orderRemoteDataSource.getOrderById(orderId);
        return Right(result);
    }catch(e){
    return Left(ServerFailure(('Get Order By Id Server Failure Repository ${e.toString()}')));
    }
    }else{
    return Left(NetworkFailure('Check Network (repository)'));
    }
  }

  @override
  Future<Either<Failure, List<OrderItem>>> getOrderItemsByOrderId(int orderId) async{
    if(await networkInfo.isConnected){
      try{
        final result = await orderRemoteDataSource.getOrderItemsByOrderId(orderId);
        return Right(result);
    }catch(e){
    return Left(ServerFailure(('Get OrderItems By Order Id Server Failure Repository ${e.toString()}')));
    }
    }else{
    return Left(NetworkFailure('Check Network (repository)'));
    }
  }

  @override
  Future<Either<Failure, OrderEntity>> updateOrder(int orderId, List<OrderItem> orderItems, String description) async{
    if(await networkInfo.isConnected){
      try{
        final orderItemsModel = orderItems.map((orderItem)=> OrderItemModel.fromEntity(orderItem)).toList();
        final result = await orderRemoteDataSource.updateOrder(orderId, orderItemsModel, description);
        return Right(result);
      }catch(e){
        return Left(ServerFailure(('Update Order Server Failure Repository ${e.toString()}')));
      }
    }else{
      return Left(NetworkFailure('Check Network (repository)'));
    }
  }

  @override
  Future<Either<Failure, OrderEntity>> updateOrderStatus(int orderId, OrderStatus orderStatus) async{
    if(await networkInfo.isConnected){
      try{
        final result = await orderRemoteDataSource.updateOrderStatus(orderId, orderStatus);
        return Right(result);
    }catch(e){
    return Left(ServerFailure(('Update Order Status Server Failure Repository ${e.toString()}')));
    }
    }else{
    return Left(NetworkFailure('Check Network (repository)'));
    }
  }

}