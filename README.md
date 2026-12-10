# Movies App (Team Project)

A cross-platform movie discovery and catalog mobile application built with **Flutter** and **Dart**. Users can browse categorized movies, search titles, inspect detailed movie metadata (cast, genres, ratings, screenshots, and similar movies), and manage persistent watchlists and user profiles backed by **Firebase**.

## Features

- **Onboarding & Authentication:** Interactive onboarding flow plus secure Email/Password login, registration, and password reset powered by **Firebase Authentication**.
- **Movie Discovery & Browsing:** Categorized movie feeds, featured carousels, genre filtering (`Browse`), and real-time movie search.
- **Rich Movie Details:** Ratings, runtime/year stats, cast cards, screenshots gallery, genre chips, and similar movie recommendations.
- **Watchlist & User Profile:** Persistent watchlist bookmarking, watch history, custom avatar picker, and profile editing backed by **Cloud Firestore**.
- **Localization & Responsive UI:** Multi-language support (`easy_localization`) and adaptive layouts across screen sizes (`flutter_screenutil`).

## Built With

- **Framework & Language:** Flutter, Dart
- **State Management:** Bloc / Cubit (`flutter_bloc`), Provider
- **Networking:** RESTful APIs, `dio`, `cached_network_image`
- **Backend & Cloud:** Firebase Authentication, Cloud Firestore
- **UI & Localization:** `flutter_screenutil`, `easy_localization`, `flutter_svg`, `google_fonts`

## Project Structure

```text
lib/
├── core/
│   ├── api/            # Dio REST API service
│   ├── models/         # Movie data models
│   ├── routes/         # App routing configuration
│   ├── theme/          # App theme & colors
│   └── widgets/        # Reusable shared UI & Firebase helpers
├── features/
│   ├── auth/           # Login, Register & Forgot Password screens
│   ├── browse/         # Genre & category browsing
│   ├── cubit/          # User state management (Cubit)
│   ├── home/           # Home feed, HomeCubit & main navigation layout
│   ├── models/         # User profile models
│   ├── movie_details/  # Movie details, cast, screenshots & watchlist button
│   ├── onboarding/     # Onboarding screens
│   ├── profile/        # User profile, watchlist/history tabs & avatar editor
│   ├── provider/       # User provider state
│   ├── search/         # Movie search screen
│   └── splash/         # Splash screen
└── main.dart
```

## Run Locally

1. Install dependencies:
   ```bash
   flutter pub get
   ```
2. Run the app:
   ```bash
   flutter run
   ```
