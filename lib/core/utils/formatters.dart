import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant_type.dart';

const _months = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

String formatDate(DateTime date) =>
    '${date.day} ${_months[date.month - 1]} ${date.year}';

String formatTime(DateTime date) =>
    '${date.hour.toString().padLeft(2, '0')}:'
    '${date.minute.toString().padLeft(2, '0')}';

String formatPrice(num price) => '${price.toStringAsFixed(2)} TND';

/// `PENDING` -> `Pending`
String formatEnum(Enum value) {
  final words = value.name.replaceAll('_', ' ').toLowerCase();
  return '${words[0].toUpperCase()}${words.substring(1)}';
}

String formatGuests(int count) => count == 1 ? '1 guest' : '$count guests';

String formatRestaurantType(RestaurantType type) =>
    type == RestaurantType.FASTFOOD ? 'Fast Food' : 'Restaurant';
