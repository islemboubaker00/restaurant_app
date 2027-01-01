import 'package:reestaurant_app/core/utils/json_parsing.dart';
import 'package:reestaurant_app/core/config/app_config.dart';
import 'package:reestaurant_app/core/utils/app_logger.dart';
import 'dart:async';

import 'package:dio/dio.dart';
import 'package:reestaurant_app/core/storage/secure_storage.dart';
import 'package:reestaurant_app/features/order/data/models/order_model.dart';

import '../../../../core/errors/exception.dart';
import '../../domain/entities/order_status.dart';
import '../models/order_item_model.dart';

abstract class OrderRemoteDataSource {
  Future<OrderModel> createOrder(
      List<OrderItemModel> orderItems,
      int restaurantId,
      String description,
      );
  Future<OrderModel> updateOrder(
      int orderId,
      List<OrderItemModel> orderItems,
      String description,
      );
  Future<OrderModel> getOrderById(int orderId);

  Future<List<OrderModel>> getAllOrders();

  Future<OrderModel> updateOrderStatus(
      int orderId,
      OrderStatus orderStatus,
      );
  Future<List<OrderItemModel>> getOrderItemsByOrderId(int orderId);
  Future<void> deleteOrder(int orderId);
  Future<void> deleteOrderItem(int orderItemId);
}
class OrderRemoteDataSourceImpl implements OrderRemoteDataSource{
  final SecureStorage secureStorage;
  final Dio dio = Dio(BaseOptions(
    baseUrl: '${AppConfig.apiBaseUrl}/order'
  ));

  OrderRemoteDataSourceImpl({required this.secureStorage});
  @override
  Future<OrderModel> createOrder(
      List<OrderItemModel> orderItems,
      int restaurantId,
      String description
  )async{
    try{
      final token = await secureStorage.getToken();
      final result= await dio.post(
          "",
          data: {
            'restaurantId': restaurantId,
            'description': description,
            'orderItems':orderItems.map((orderItem)=> orderItem.toJson()).toList()
          },options: Options(headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token"
      }));
      if(isSuccess(result.statusCode)){
        return OrderModel.fromJson(result.data);
      }else{
        return throw ServerException();
      }
    }catch(e){
      logDebug('CREATE ORDER ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<void> deleteOrder(int orderId) async{
    try{
      final token = await secureStorage.getToken();
      final result= await dio.delete(
          "/$orderId",
          options: Options(headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token"
      }));
      if(isSuccess(result.statusCode)){
        return;
      }else{
        throw ServerException();
      }
    }catch(e){
      logDebug('DELETE ORDER ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<void> deleteOrderItem(int orderItemId) async{
    try{
      final token = await secureStorage.getToken();
      final result= await dio.delete(
          "/item/$orderItemId",
          options: Options(headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer $token"
          }));
      if(isSuccess(result.statusCode)){
        return;
      }else{
        throw ServerException();
      }
    }catch(e){
      logDebug('DELETE ORDER ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<List<OrderModel>> getAllOrders() async{
    try{
      final token = await secureStorage.getToken();
      final result= await dio.get(
          ""
          ,options: Options(headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token"
      }));
      if(isSuccess(result.statusCode)){
        return (result.data as List)
            .map((e)=> OrderModel.fromJson(e)).toList();
      }else{
        return throw ServerException();
      }
    }catch(e){
      logDebug('GET ALL ORDERS ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<OrderModel> getOrderById(int orderId) async{
    try{
      final token = await secureStorage.getToken();
      final result= await dio.get(
          "/$orderId"
          ,options: Options(headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token"
      }));
      if(isSuccess(result.statusCode)){
        return OrderModel.fromJson(result.data);
      }else{
        return throw ServerException();
      }
    }catch(e){
      logDebug('GET ORDER BY ID ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<List<OrderItemModel>> getOrderItemsByOrderId(int orderId) async{
    try{
      final token = await secureStorage.getToken();
      final result= await dio.get(
          "/$orderId/items"
          ,options: Options(headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token"
      }));
      if(isSuccess(result.statusCode)){
        return (result.data as List)
            .map((e)=> OrderItemModel.fromJson(e)).toList();
      }else{
        return throw ServerException();
      }
    }catch(e){
      logDebug('GET ORDER ITEMS BY ORDER ID ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<OrderModel> updateOrder(
      int orderId,
      List<OrderItemModel> orderItems,
      String description
      ) async{
    try{
      final token = await secureStorage.getToken();
      final result= await dio.put(
          "/$orderId",
          data: {
            'orderItems':orderItems.map((orderItem)=> orderItem.toJson()).toList(),
            'description': description
          },options: Options(headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token"
      }));
      if(isSuccess(result.statusCode)){
        return OrderModel.fromJson(result.data);
      }else{
        return throw ServerException();
      }
    }catch(e){
      logDebug('UPDATE ORDER ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<OrderModel> updateOrderStatus(
      int orderId,
      OrderStatus orderStatus
      ) async{
    try{
      final token = await secureStorage.getToken();
      final result= await dio.patch(
          "/$orderId/status",
          data: {
            'status': orderStatus.name
          },options: Options(headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token"
      }));
      if(isSuccess(result.statusCode)){
        return OrderModel.fromJson(result.data);
      }else{
        return throw ServerException();
      }
    }catch(e){
      logDebug('UPDATE ORDER STATUS ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

}