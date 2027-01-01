/// Finds the enum value called [name], ignoring case.
T parseEnum<T extends Enum>(List<T> values, Object? name, {required T orElse}) {
  final wanted = name?.toString().toLowerCase();
  return values.firstWhere(
    (value) => value.name.toLowerCase() == wanted,
    orElse: () => orElse,
  );
}

/// Parses a JSON array, treating a missing one as empty.
List<T> parseList<T>(Object? json, T Function(Map<String, dynamic>) fromJson) =>
    (json as List? ?? const [])
        .map((e) => fromJson(e as Map<String, dynamic>))
        .toList();

/// Whether the server accepted the request (200 OK, 201 Created, 204...).
bool isSuccess(int? statusCode) =>
    statusCode != null && statusCode >= 200 && statusCode < 300;
