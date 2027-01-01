import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/core_providers.dart';
import 'package:reestaurant_app/features/restaurant_request/data/datasources/restaurant_request_remote_data_source.dart';
import 'package:reestaurant_app/features/restaurant_request/data/repositoriesImpl/restaurant_request_repository_impl.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/entities/restaurant_request.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/repositories/restaurant_request_repository.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/usecases/create_restaurant_request.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/usecases/get_pending_restaurant_requests.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/usecases/update_restaurant_request_status.dart';
import 'package:reestaurant_app/features/restaurant_request/presentation/notifiers/list_restaurant_request_notifier.dart';
import 'package:reestaurant_app/features/restaurant_request/presentation/notifiers/request_accepted_notifier.dart';
import 'package:reestaurant_app/features/restaurant_request/presentation/notifiers/restaurant_request_notifier.dart';

final restaurantRequestProvider = AsyncNotifierProvider<RestaurantRequestNotifier,RestaurantRequest?>(
  RestaurantRequestNotifier.new
);
final restaurantRequestRemoteDataSource = Provider<RestaurantRequestRemoteDataSource>(
    (ref){
      return RestaurantRequestRemoteDataSourceImpl(secureStorage: ref.watch(secureStorageProvider));
    }
);
final restaurantRequestRepository = Provider<RestaurantRequestRepository>(
    (ref){
      return RestaurantRequestRepositoryImpl(
          restaurantRequestRemoteDataSource: ref.watch(restaurantRequestRemoteDataSource),
          networkInfo: ref.watch(networkInfoProvider)
      );
    }
);
final createRestaurantRequestProvider = Provider<CreateRestaurantRequest>(
    (ref){
      return CreateRestaurantRequest(repository: ref.watch(restaurantRequestRepository));
    }
);

// Admin
final listRestaurantRequestProvider = AsyncNotifierProvider<ListRestaurantRequestNotifier,List<RestaurantRequest>>(
  ListRestaurantRequestNotifier.new
);
final getPendingRestaurantRequestsProvider = Provider<GetPendingRestaurantRequests>(
    (ref){
      return GetPendingRestaurantRequests(repository: ref.watch(restaurantRequestRepository));
    }
);
final updateRestaurantRequestStatusProvider = Provider<UpdateRestaurantRequestStatus>(
    (ref){
      return UpdateRestaurantRequestStatus(repository: ref.watch(restaurantRequestRepository));
    }
);

// "Your request is accepted" banner
final requestAcceptedProvider = NotifierProvider<RequestAcceptedNotifier,bool>(
  RequestAcceptedNotifier.new
);
