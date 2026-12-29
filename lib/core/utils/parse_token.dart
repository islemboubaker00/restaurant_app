import 'package:reestaurant_app/core/utils/app_logger.dart';
import 'dart:convert';

import '../../features/auth/data/models/user_model.dart';

UserModel parseJwt(String token) {
  final parts = token.split('.');
  if (parts.length != 3) {
    throw Exception('invalid token');
  }

  final payload = _decodeBase64(parts[1]);
  final payloadMap = json.decode(payload);

  if (payloadMap is! Map<String, dynamic>) {
    throw Exception('invalid payload');
  }
  return UserModel.fromJson(payloadMap);
}

String _decodeBase64(String str) {
  String output = str.replaceAll('-', '+').replaceAll('_', '/');

  switch (output.length % 4) {
    case 0:
      break;
    case 2:
      output += '==';
      break;
    case 3:
      output += '=';
      break;
    default:
      throw Exception('Illegal base64url string!"');
  }

  return utf8.decode(base64Url.decode(output));
}

Map<String, dynamic> _parseJwt(String token) {
  final parts = token.split('.');
  if (parts.length != 3) {
    throw FormatException('Invalid token format');
  }

  final String decoded =
      utf8.decode(base64Url.decode(base64Url.normalize(parts[1])));
  return json.decode(decoded);
}

bool isTokenExpired(String token) {
  try {
    final Map<String, dynamic> payload = _parseJwt(token);
    final int expirationTimeInSeconds = payload['exp'];
    final DateTime expirationDateTime =
        DateTime.fromMillisecondsSinceEpoch(expirationTimeInSeconds * 1000);

    return DateTime.now().isAfter(expirationDateTime);
  } catch (e) {
    logDebug('Error parsing or checking token expiration: $e');
    return true;
  }
}
