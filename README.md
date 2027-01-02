# Seatly

A restaurant app for reserving tables and ordering food, with a Flutter client and its own Spring Boot backend.

## Screenshots

| Home | Menu | Reservation |
|:---:|:---:|:---:|
| <img src="screenshots/home.png" alt="Home screen with restaurants" width="260"> | <img src="screenshots/menu.png" alt="Restaurant menu" width="260"> | <img src="screenshots/reservation.png" alt="Booking a table" width="260"> |

| Restaurant owner | Admin |
|:---:|:---:|
| <img src="screenshots/owner.png" alt="Owner dashboard with reservations and orders" width="260"> | <img src="screenshots/admin.png" alt="Admin page with restaurant requests" width="260"> |

## Features

**Guests and customers**
- Browse and search restaurants and view their menus
- Sign up to reserve tables, order food and save favorites
- See their own reservations and orders
- Apply to register a restaurant

**Restaurant owners**
- See all reservations and orders in one overview
- Accept or reject reservations
- Accept or decline orders and mark them as prepared or delivered
- Edit the restaurant profile, menu categories and menu items

**Admins**
- Accept or reject restaurant requests

## Tech stack

| Part | Technologies |
|---|---|
| App | Flutter, Dart, Riverpod, go_router, Dio |
| Backend | Java 21, Spring Boot, Spring Security, Spring Data JPA, MapStruct |
| Database | PostgreSQL 17 with Docker Compose |
| Login | JWT, BCrypt password hashing |

## Architecture

The app follows Clean Architecture. Features are split into three layers, and Riverpod provides the dependencies:

```text
lib/
├── core/            config, errors, navigation, network, storage, theme
└── features/
    └── reservation/
        ├── data/          data sources, models, repository implementations
        ├── domain/        entities, repository interfaces, use cases
        └── presentation/  notifiers, providers, screens, widgets
```

The backend is a REST API built from controllers, services and repositories, with DTOs and central error handling. Access depends on the role: customer, restaurant or admin.

## Security

- The app keeps the login token in secure storage
- Release builds only accept `https` addresses (except localhost)
- The JWT signing key is read from the environment and is not stored in the repository

## Getting started

You need the Flutter SDK, Java 21 and Docker.

### 1. Backend

```sh
cd backend
docker compose up -d
openssl rand -base64 32   # creates a signing key
```

Open `backend/` in IntelliJ and add a run configuration of type **Application** with the main class `com.restaurant.restaurant.RestaurantApplication`. Set `JWT_SECRET` to that key in its environment variables, then run it.

`DB_URL`, `DB_USERNAME` and `DB_PASSWORD` override the local database defaults.

### 2. App

```sh
flutter pub get
flutter run
```

The app connects to `http://localhost:8080` by default. On the Android emulator, use:

```sh
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8080
```

## Author

**Islem Boubaker** – [github.com/islemboubaker00](https://github.com/islemboubaker00)

© 2027 Islem Boubaker. All rights reserved.
