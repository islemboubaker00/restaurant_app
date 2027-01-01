import 'package:dartz/dartz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reestaurant_app/core/core_providers.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/storage/secure_storage.dart';
import 'package:reestaurant_app/features/auth/domain/entities/role.dart';
import 'package:reestaurant_app/features/auth/domain/entities/user.dart';
import 'package:reestaurant_app/features/auth/domain/repositories/authRepository.dart';
import 'package:reestaurant_app/features/auth/presentation/providers/auth_providers.dart';
import 'package:reestaurant_app/features/dashboard/domain/entities/dashboard.dart';
import 'package:reestaurant_app/features/dashboard/domain/entities/order_summary.dart';
import 'package:reestaurant_app/features/dashboard/domain/entities/reservation_summary.dart';
import 'package:reestaurant_app/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:reestaurant_app/features/dashboard/presentation/providers/dashboard_dependencies.dart';
import 'package:reestaurant_app/features/menu/domain/entities/menu_category.dart';
import 'package:reestaurant_app/features/menu/domain/entities/menu_item.dart';
import 'package:reestaurant_app/features/menu/domain/repositories/menu_repository.dart';
import 'package:reestaurant_app/features/menu/presentation/providers/menu_category_providers.dart';
import 'package:reestaurant_app/features/order/domain/entities/order_entity.dart';
import 'package:reestaurant_app/features/order/domain/entities/order_item.dart';
import 'package:reestaurant_app/features/order/domain/entities/order_status.dart';
import 'package:reestaurant_app/features/order/domain/repositories/order_repository.dart';
import 'package:reestaurant_app/features/order/presentation/providers/order_provider.dart';
import 'package:reestaurant_app/features/reservation/domain/entities/reservation_entity.dart';
import 'package:reestaurant_app/features/reservation/domain/entities/reservation_status.dart';
import 'package:reestaurant_app/features/reservation/domain/repositories/reservation_repository.dart';
import 'package:reestaurant_app/features/reservation/presentation/providers/reservation_providers.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant_type.dart';
import 'package:reestaurant_app/features/restaurant/domain/repositories/restaurant_repository.dart';
import 'package:reestaurant_app/features/restaurant/presentation/providers/restaurant_providers.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/entities/restaurant_request.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/entities/restaurant_request_status.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/repositories/restaurant_request_repository.dart';
import 'package:reestaurant_app/features/restaurant_request/presentation/providers/restaurant_request_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

const pizzeria = Restaurant(
  id: 1,
  name: 'Bella Napoli',
  restaurantType: RestaurantType.RESTAURANT,
  address: '12 Rue de Marseille, Tunis',
  phoneNumber: '+216 71 000 111',
  email: 'hello@bellanapoli.example',
);
const burgers = Restaurant(
  id: 2,
  name: 'Burger Corner',
  restaurantType: RestaurantType.FASTFOOD,
  address: '4 Avenue Bourguiba, Sousse',
  phoneNumber: '+216 73 000 222',
  email: 'hi@burgercorner.example',
);

User userWith(Role role) => User(
  id: 7,
  name: 'Sami',
  email: 'sami@example.com',
  phone: '20000000',
  role: role,
  restaurant: role == Role.RESTAURANT ? pizzeria : null,
);

RestaurantRequest requestWith(RestaurantRequestStatus status) =>
    RestaurantRequest(
      id: 3,
      name: 'Chez Sami',
      description: 'Cozy',
      address: 'Tunis',
      restaurantType: RestaurantType.FASTFOOD,
      phoneNumber: '20000000',
      email: 'chez@sami.example',
      status: status,
      createdAt: date,
    );

/// A customer waiting for an answer, or the same user once accepted.
User applicant({required bool accepted}) => User(
  id: 7,
  name: 'Sami',
  email: 'sami@example.com',
  phone: '20000000',
  role: accepted ? Role.RESTAURANT : Role.CUSTOMER,
  restaurant: accepted ? pizzeria : null,
  restaurantRequest: requestWith(
    accepted
        ? RestaurantRequestStatus.APPROVED
        : RestaurantRequestStatus.PENDING,
  ),
);

const menu = [
  MenuCategory(
    id: 1,
    name: 'Pizzas',
    description: 'Wood fired',
    menuItems: [
      MenuItem(
        id: 11,
        name: 'Margherita',
        description: 'Tomato, mozzarella and basil',
        price: 18,
        isAvailable: true,
        orderItems: [],
      ),
      MenuItem(
        id: 12,
        name: 'Truffle',
        description: 'Black truffle cream',
        price: 32.5,
        isAvailable: false,
        orderItems: [],
      ),
    ],
  ),
];

class FakeStorage extends Fake implements SecureStorage {
  String? token;

  @override
  Future<String?> getToken() async => token;

  @override
  Future<void> saveToken(String token) async => this.token = token;

  @override
  Future<void> deleteToken() async => token = null;
}

class FakeAuth extends Fake implements AuthRepository {
  final FakeStorage storage;
  final Role role;
  String? email;
  String? password;

  /// Answered instead of a plain user with [role].
  User? user;
  int currentUserCalls = 0;

  FakeAuth(this.storage, this.role);

  @override
  Future<Either<Failure, User>> signIn(String email, String password) async {
    this.email = email;
    this.password = password;
    if (password != 'correct-password') {
      return const Left(ServerFailure('bad credentials'));
    }
    storage.token = 'token';
    return Right(user ?? userWith(role));
  }

  @override
  Future<Either<Failure, User>> signup(
    String name,
    String email,
    String phone,
    String mdp,
  ) async => Right(userWith(role));

  @override
  Future<Either<Failure, User>> getCurrentUser() async {
    currentUserCalls++;
    return storage.token == null
        ? const Left(ServerFailure('no token'))
        : Right(user ?? userWith(role));
  }

  @override
  Future<Either<Failure, void>> logOut() async {
    storage.token = null;
    return const Right(null);
  }
}

class FakeRestaurants extends Fake implements RestaurantRepository {
  @override
  Future<Either<Failure, List<Restaurant>>> getAllRestaurants() async =>
      const Right([pizzeria, burgers]);
}

class FakeMenu extends Fake implements MenuRepository {
  final deletedItems = <int>[];

  @override
  Future<Either<Failure, List<MenuCategory>>> getAllMenuCategory(
    int restaurantId,
  ) async =>
      const Right(menu);

  @override
  Future<Either<Failure, void>> deleteMenuItem(int id) async {
    deletedItems.add(id);
    return const Right(null);
  }
}

final date = DateTime(2030, 5, 17, 20, 30);

class FakeDashboard extends Fake implements DashboardRepository {
  final Role role;

  FakeDashboard(this.role);

  @override
  Future<Either<Failure, Dashboard>> getDashboardDetails() async => Right(
    Dashboard(
      user: userWith(role),
      reservations: [
        ReservationSummary(
          reservationId: 5,
          restaurantId: 1,
          restaurantName: 'Bella Napoli',
          date: date,
          peopleCount: 4,
          reservationStatus: ReservationStatus.PENDING,
        ),
      ],
      orders: [
        OrderSummary(
          orderId: 9,
          restaurantId: 1,
          restaurantName: 'Bella Napoli',
          orderStatus: OrderStatus.PENDING,
          totalPrice: 36,
          createdAt: date,
        ),
      ],
      conversations: const [],
    ),
  );
}

class FakeReservations extends Fake implements ReservationRepository {
  final statuses = <ReservationStatus>[];

  Reservation _reservation(ReservationStatus status) => Reservation(
    id: 5,
    userName: 'Sami',
    restaurantName: 'Bella Napoli',
    phoneNumber: '20000000',
    reservationDate: date,
    peopleCount: 4,
    status: status,
  );

  @override
  Future<Either<Failure, Reservation>> getReservation(int id) async =>
      Right(_reservation(ReservationStatus.PENDING));

  @override
  Future<Either<Failure, Reservation>> updateReservationStatus(
    int id,
    ReservationStatus status,
  ) async {
    statuses.add(status);
    return Right(_reservation(status));
  }
}

class FakeOrders extends Fake implements OrderRepository {
  List<OrderItem>? createdItems;

  final _order = OrderEntity(
    orderId: 9,
    orderItems: const [
      OrderItem(
        id: 1,
        name: 'Margherita',
        quantity: 2,
        menuItemId: 11,
        price: 18,
      ),
    ],
    restaurantId: 1,
    restaurantName: 'Bella Napoli',
    updatedAt: date,
    description: 'Extra basil',
    orderStatus: OrderStatus.PENDING,
    totalPrice: 36,
  );

  @override
  Future<Either<Failure, OrderEntity>> createOrder(
    List<OrderItem> orderItems,
    int restaurantId,
    String description,
  ) async {
    createdItems = orderItems;
    return Right(_order);
  }

  @override
  Future<Either<Failure, OrderEntity>> getOrderById(int orderId) async =>
      Right(_order);
}

class FakeRequests extends Fake implements RestaurantRequestRepository {
  final statuses = <RestaurantRequestStatus>[];
  bool works = true;

  @override
  Future<Either<Failure, List<RestaurantRequest>>>
  getPendingRestaurantRequests() async => Right([
    if (statuses.isEmpty) requestWith(RestaurantRequestStatus.PENDING),
  ]);

  @override
  Future<Either<Failure, RestaurantRequest>> updateRestaurantRequestStatus(
    int id,
    RestaurantRequestStatus status,
  ) async {
    if (!works) return const Left(ServerFailure('email used'));
    statuses.add(status);
    return Right(requestWith(status));
  }
}

/// The whole app with a fake server.
class FakeBackend {
  final Role role;
  final storage = FakeStorage();
  late final auth = FakeAuth(storage, role);
  final menuRepository = FakeMenu();
  final orders = FakeOrders();
  final reservations = FakeReservations();
  final requests = FakeRequests();

  FakeBackend({this.role = Role.CUSTOMER});

  Future<ProviderContainer> container({
    Map<String, Object> preferences = const {},
  }) async {
    SharedPreferences.setMockInitialValues(preferences);
    final overrides = <Override>[
      sharedPreferencesProvider.overrideWithValue(
        await SharedPreferences.getInstance(),
      ),
      secureStorageProvider.overrideWithValue(storage),
      authRepositoryProvider.overrideWithValue(auth),
      restaurantRepositoryProvider.overrideWithValue(FakeRestaurants()),
      menuRepositoryProvider.overrideWithValue(menuRepository),
      dashboardRepositoryProvider.overrideWithValue(FakeDashboard(role)),
      reservationRepositoryProvider.overrideWithValue(reservations),
      orderRepositoryProvider.overrideWithValue(orders),
      restaurantRequestRepository.overrideWithValue(requests),
    ];
    final container = ProviderContainer(
      overrides: overrides,
      retry: (_, _) => null,
    );
    addTearDown(container.dispose);
    return container;
  }
}
