import 'package:reestaurant_app/core/utils/json_parsing.dart';
import 'package:reestaurant_app/core/config/app_config.dart';
import 'package:reestaurant_app/core/utils/app_logger.dart';
import 'package:dio/dio.dart';
import 'package:reestaurant_app/core/errors/exception.dart';
import 'package:reestaurant_app/core/storage/secure_storage.dart';
import 'package:reestaurant_app/features/dashboard/data/models/dashboard_model.dart';

abstract class DashboardRemoteDataSource {
  Future<DashboardModel> getDashboard();
}
class DashboardRemoteDataSourceImpl implements DashboardRemoteDataSource{
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: '${AppConfig.apiBaseUrl}/users',
    ));
  final SecureStorage secureStorage;
  DashboardRemoteDataSourceImpl({
    required this.secureStorage
  });

  @override
  Future<DashboardModel> getDashboard() async{
    try{
      final token = await secureStorage.getToken();
      final response = await dio.get(
          "/me/dashboard", options: Options(headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
        "Authorization": "Bearer $token"
      }));
      logDebug(response.statusCode);
      if (isSuccess(response.statusCode)) {
        return DashboardModel.fromJson(response.data);
      } else {
        return throw ServerException();
      }
    }catch (e){
      logDebug('DASHBOARD REMOTE DATA SOURCE ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

}