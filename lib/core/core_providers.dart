import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:reestaurant_app/core/storage/secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'network/network_info.dart';

final connectionCheckerProvider = Provider<InternetConnectionChecker>(
        (ref) {
      return InternetConnectionChecker.createInstance();
    }
);
final networkInfoProvider = Provider<NetworkInfo>(
        (ref){
      return NetworkInfoImpl(ref.watch(connectionCheckerProvider));
    }
);
final sharedPreferencesProvider = Provider<SharedPreferences>(
        (ref) {
      throw UnimplementedError();
    }
);
final flutterSecureStorageProvider = Provider<FlutterSecureStorage>(
        (ref){
      return FlutterSecureStorage();
    }
);
final secureStorageProvider = Provider<SecureStorage>(
        (ref){
      return SecureStorage(ref.watch(flutterSecureStorageProvider));
    }
);