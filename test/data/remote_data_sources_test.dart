import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reestaurant_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:reestaurant_app/features/dashboard/data/datasources/dashboard_remote_data_source.dart';
import 'package:reestaurant_app/features/menu/data/datasources/menu_remote_data_source.dart';
import 'package:reestaurant_app/features/order/data/datasources/order_remote_data_source.dart';
import 'package:reestaurant_app/features/order/data/models/order_item_model.dart';
import 'package:reestaurant_app/features/order/domain/entities/order_status.dart';
import 'package:reestaurant_app/features/reservation/data/datasources/reservation_remote_data_source.dart';
import 'package:reestaurant_app/features/reservation/domain/entities/reservation_status.dart';
import 'package:reestaurant_app/features/restaurant/data/datasources/restaurant_remote_data_source.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant_type.dart';
import 'package:reestaurant_app/features/restaurant_request/data/datasources/restaurant_request_remote_data_source.dart';

import 'package:reestaurant_app/features/restaurant_request/domain/entities/restaurant_request_status.dart';

import '../helpers/fakes.dart';

/// Records the last request and answers with [json].
class FakeServer implements HttpClientAdapter {
  final Object? json;
  final int status;
  late RequestOptions request;
  Object? body;

  FakeServer(this.json, {this.status = 200});

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    request = options;
    final bytes = [...?await requestStream?.expand((b) => b).toList()];
    body = bytes.isEmpty ? null : jsonDecode(utf8.decode(bytes));
    return ResponseBody.fromString(
      jsonEncode(json),
      status,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

const orderJson = {
  'orderId': 9,
  'orderItems': [
    {'id': 1, 'name': 'Pizza', 'quantity': 2, 'itemId': 11, 'price': 18},
  ],
  'restaurantId': 1,
  'restaurantName': 'Bella Napoli',
  'updatedAt': '2030-05-17T20:30:00',
  'description': '',
  'orderStatus': 'ACCEPTED',
  'totalPrice': 36,
};
const reservationJson = {
  'id': 5,
  'phoneNumber': '20000000',
  'reservationDate': '2030-05-17T20:30:00',
  'peopleCount': 4,
  'status': 'ACCEPTED',
};
const userJson = {
  'id': 7,
  'username': 'Sami',
  'email': 'sami@example.com',
  'phoneNumber': '20000000',
  'userRole': 'CUSTOMER',
  'restaurantRequest': {
    'id': 1,
    'name': 'Chez Sami',
    'description': 'Cozy',
    'address': 'Tunis',
    'restaurantType': 'FASTFOOD',
    'phoneNumber': '20000000',
    'email': 'sami@example.com',
    'status': 'APPROVED',
    'updatedAt': '2030-05-17T20:30:00',
  },
};

void main() {
  final storage = FakeStorage()..token = 'abc';

  test('current user sends the token and parses the request', () async {
    final server = FakeServer(userJson);
    final source = AuthRemoteDataSourceImpl(secureStorage: storage)
      ..dio.httpClientAdapter = server;
    final user = await source.getCurrentUser();
    expect(server.request.headers['Authorization'], 'Bearer abc');
    expect(user.restaurantRequest!.restaurantType, RestaurantType.FASTFOOD);
  });

  test('menu parses items and whole or decimal prices', () async {
    final server = FakeServer([
      {
        'id': 1,
        'name': 'Pizzas',
        'description': '',
        'menuItems': [
          for (final price in [18, 32.5])
            {
              'id': 11,
              'name': 'Pizza',
              'description': '',
              'price': price,
              'isAvailable': true,
            },
        ],
      },
    ]);
    final source = MenuRemoteDataSourceImpl(secureStorage: storage)
      ..dio.httpClientAdapter = server;
    final categories = await source.getAllMenuCategory(1);
    expect(server.request.uri.path, '/menu/categories');
    expect(server.request.uri.queryParameters, {'restaurantId': '1'});
    expect(categories.single.menuItems.map((i) => i.price), [18, 32.5]);
  });

  test('a guest reads the menu without a token header', () async {
    final server = FakeServer([]);
    final source = MenuRemoteDataSourceImpl(secureStorage: FakeStorage())
      ..dio.httpClientAdapter = server;
    await source.getAllMenuCategory(1);
    expect(server.request.headers.containsKey('Authorization'), isFalse);
  });

  test('editing a restaurant sends its name and keeps its photo', () async {
    final server = FakeServer({
      'id': 1,
      'name': 'Bella Napoli',
      'restaurantType': 'RESTAURANT',
      'address': 'Tunis',
      'phoneNumber': '20000000',
      'email': 'hello@bellanapoli.example',
      'imageUrl': 'https://example.com/photo.jpg',
    });
    final source = RestaurantRemoteDataSourceImpl(secureStorage: storage)
      ..dio.httpClientAdapter = server;
    await source.updateRestaurant(
      1,
      'Bella Napoli',
      RestaurantType.RESTAURANT,
      'Tunis',
      '20000000',
      'hello@bellanapoli.example',
      'https://example.com/photo.jpg',
    );
    final body = server.body! as Map;
    expect(body['name'], 'Bella Napoli');
    expect(body['imageUrl'], 'https://example.com/photo.jpg');
  });

  test('dashboard parses dates and whole-number totals', () async {
    final server = FakeServer({
      'user': userJson,
      'upcomingReservations': [
        {
          'id': 5,
          'restaurantId': 1,
          'restaurantName': 'Bella Napoli',
          'date': '2030-05-17T20:30:00',
          'peopleCount': 4,
          'status': 'PENDING',
        },
      ],
      'activeOrders': [
        {
          'id': 9,
          'restaurantId': 1,
          'restaurantName': 'Bella Napoli',
          'orderStatus': 'PENDING',
          'totalPrice': 36,
          'createdAt': '2030-05-17T20:30:00',
        },
      ],
      'recentConversations': [
        {
          'id': 1,
          'restaurantId': 1,
          'restaurantName': 'Bella Napoli',
          'lastMessage': 'Hi',
          'lastMessageAt': '2030-05-17T20:30:00',
          'readAt': null,
        },
      ],
    });
    final source = DashboardRemoteDataSourceImpl(secureStorage: storage)
      ..dio.httpClientAdapter = server;
    final dashboard = await source.getDashboard();
    expect(dashboard.reservations.single.date, date);
    expect(dashboard.orders.single.totalPrice, 36.0);
    expect(dashboard.orders.single.orderId, 9);
    expect(dashboard.conversations.single.conversationId, 1);
  });

  test('reservations send readable JSON and accept 201 Created', () async {
    final server = FakeServer(reservationJson, status: 201);
    final source = ReservationRemoteDataSourceImpl(secureStorage: storage)
      ..dio.httpClientAdapter = server;
    final created = await source.createReservation(1, '20000000', date, 4);
    expect(server.body, {
      'restaurantId': 1,
      'phoneNumber': '20000000',
      'reservationDate': '2030-05-17T20:30:00.000',
      'peopleCount': 4,
    });
    expect(created.reservationDate, date);

    await source.updateReservationStatus(5, ReservationStatus.ACCEPTED);
    expect(server.body, {'status': 'ACCEPTED'});
    expect(server.request.method, 'PATCH');
    expect(server.request.uri.path, '/reservation/5/status');
  });

  test('orders are created, updated and deleted by their id', () async {
    final server = FakeServer(orderJson);
    final source = OrderRemoteDataSourceImpl(secureStorage: storage)
      ..dio.httpClientAdapter = server;
    final order = await source.createOrder(
      const [
        OrderItemModel(
          id: 0,
          name: 'Pizza',
          quantity: 2,
          menuItemId: 11,
          price: 18,
        ),
      ],
      1,
      '',
    );
    expect(order.orderItems.single.price, 18);
    expect((server.body! as Map)['orderItems'], [
      {'id': 0, 'name': 'Pizza', 'quantity': 2, 'menuItemId': 11, 'price': 18},
    ]);

    await source.updateOrderStatus(9, OrderStatus.PREPARED);
    expect(server.body, {'status': 'PREPARED'});
    expect(server.request.method, 'PATCH');
    expect(server.request.uri.path, '/order/9/status');
    await source.deleteOrder(9);
    expect(server.request.uri.path, '/order/9');
    await source.deleteOrderItem(4);
    expect(server.request.uri.path, '/order/item/4');
  });

  test('partner application sends the type by name', () async {
    final server = FakeServer(userJson['restaurantRequest']);
    final source = RestaurantRequestRemoteDataSourceImpl(secureStorage: storage)
      ..dio.httpClientAdapter = server;
    await source.createRestaurantRequest(
      'Chez Sami',
      'Cozy',
      'Tunis',
      RestaurantType.FASTFOOD,
      '20000000',
      'sami@example.com',
    );
    expect((server.body! as Map)['restaurantType'], 'FASTFOOD');
  });

  test('admin reads the pending requests and answers one', () async {
    final list = FakeServer([userJson['restaurantRequest']]);
    final source = RestaurantRequestRemoteDataSourceImpl(secureStorage: storage)
      ..dio.httpClientAdapter = list;
    final requests = await source.getPendingRestaurantRequests();
    expect(requests, hasLength(1));
    expect(list.request.uri.path, '/restaurant-requests');
    expect(list.request.uri.query, 'status=PENDING');

    final answer = FakeServer(userJson['restaurantRequest']);
    source.dio.httpClientAdapter = answer;
    await source.updateRestaurantRequestStatus(
      3,
      RestaurantRequestStatus.APPROVED,
    );
    expect(answer.request.method, 'PATCH');
    expect(answer.request.uri.path, '/restaurant-requests/3/status');
    expect(answer.body, {'status': 'APPROVED'});
  });
}
