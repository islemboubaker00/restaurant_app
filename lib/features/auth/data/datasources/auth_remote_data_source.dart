import 'package:reestaurant_app/core/utils/json_parsing.dart';
import 'package:reestaurant_app/core/config/app_config.dart';
import 'package:reestaurant_app/core/utils/app_logger.dart';
import 'dart:convert';
import '../../../../core/errors/exception.dart';
import '../../../../core/storage/secure_storage.dart';
import '../models/user_model.dart';
import 'package:dio/dio.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> signIn(String email, String password);
  Future<UserModel> signup(String name, String email, String phone, String mdp);
  Future<void> logOut();
  Future<UserModel> getCurrentUser();
  Future<bool> changePassword(String oldPassword, String newPassword);
}
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource{
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: AppConfig.apiBaseUrl,
    ),);
  final SecureStorage secureStorage;
  AuthRemoteDataSourceImpl({
    required this.secureStorage
  });
  @override
  Future<bool> changePassword(String oldPassword, String newPassword) async{
    // TODO: implement changePassword
    throw UnimplementedError();
  }

  @override
  Future<UserModel> getCurrentUser() async{
    try{
      final token = await secureStorage.getToken();
      final response = await dio.get(
        "/users/me",options: Options(headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
        "Authorization": "Bearer $token"
      }));
      if(isSuccess(response.statusCode)) {
        return UserModel.fromJson(response.data);
      }else{
        return throw ServerException();
      }
    }catch(e){
      logDebug('GET CURRENT USER ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<void> logOut() async {
    await secureStorage.deleteToken();
  }

  @override
  Future<UserModel> signIn(String email, String password) async {
    try{
      final response = await dio.post(
        "/auth/login",
        data: jsonEncode({
          'email': email,
          'password': password
        }), options: Options(headers:{
        "Content-Type": "application/json",
        "Accept": "application/json"}));
      logDebug(response.statusCode);
      if(isSuccess(response.statusCode)) {
        final data = response.data;
        await secureStorage.saveToken(data['token']);
        return UserModel.fromJson(data["userResponse"]);
      }else{
        return throw ServerException();
      }
    }catch(e){
      logDebug('SIGNIN ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<UserModel> signup(String name, String email, String phone, String mdp) async{
    try{
      final response = await dio.post(
        "/auth/register",
        data: {
          'userName': name,
          'email': email,
          'number': phone,
          'password': mdp
        });
      logDebug(response.statusCode);
      if(isSuccess(response.statusCode)) {
        return UserModel.fromJson(response.data);
      }else{
        return throw ServerException();
      }
    }catch(e){
      logDebug('SIGNUP ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }
  
}