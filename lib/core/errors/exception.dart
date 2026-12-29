class ServerException implements Exception {
  final String message;

  ServerException([this.message = "Server error"]);

  @override
  String toString() => "ServerException: $message";
}

class CacheException implements Exception {}

class NetworkException implements Exception {}
