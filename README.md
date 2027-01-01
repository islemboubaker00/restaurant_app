# reestaurant_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Configuration

The backend address defaults to `http://localhost:8080`. Override it at build time:

```sh
flutter run --dart-define=API_BASE_URL=https://api.example.com
```

On the Android emulator, `localhost` is the emulator itself. Use
`--dart-define=API_BASE_URL=http://10.0.2.2:8080` to reach a backend on your computer.

Release builds only accept `https` addresses (except localhost).

## Backend

The Spring Boot backend is in `backend/`. It needs Java 21 and Docker (for PostgreSQL).

1. Start the database: `cd backend && docker compose up -d`
2. Create a signing key once: `openssl rand -base64 32`
3. Open `backend/` in IntelliJ, set `JWT_SECRET` to that key in the run configuration's
   environment variables, and run `RestaurantApplication`.

`JWT_SECRET` is required and must stay out of git. `DB_URL`, `DB_USERNAME` and
`DB_PASSWORD` override the local database defaults.
