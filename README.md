# Fitness Buddy Mobile

A comprehensive cross-platform fitness application built with Flutter, featuring AI-powered coaching, workout tracking, progress visualization, and personalized health tools.

---

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Screenshots & Screens](#screenshots--screens)
- [Tech Stack](#tech-stack)
- [Project Structure](#project-structure)
- [Data Models](#data-models)
- [Getting Started](#getting-started)
  - [Prerequisites](#prerequisites)
  - [Installation](#installation)
  - [Firebase Setup](#firebase-setup)
- [Running the App](#running-the-app)
- [Configuration](#configuration)
- [Dependencies](#dependencies)
- [Contributing](#contributing)

---

## Overview

**Fitness Buddy** is a full-featured mobile fitness application that helps users manage their health journey through personalized workouts, progress tracking, an AI fitness chatbot, and health calculators. The app targets all fitness levels — from beginners to professionals — and supports iOS, Android, Web, macOS, Windows, and Linux platforms.

---

## Features

### Authentication & User Management
- Email/password registration and login via Firebase Auth
- Google OAuth sign-in integration
- Biometric profile setup (height, weight, age, gender)
- Fitness level selection (Beginner, Intermediate, Advanced, Professional)
- Profile editing, password change, and account management

### Workout System
- Browse workouts filtered by fitness level
- Exercise demonstrations using animated GIFs (18 exercises)
- Workout details: duration, estimated calories burned, and exercise breakdowns
- Featured workout of the day on the dashboard

### Progress Tracking
- Weekly progress charts powered by fl_chart
- Metrics tracked: workout duration, calories burned, and body weight
- Historical data visualization (last 7 days)
- Real-time data from Firestore

### AI Fitness Chatbot
- Powered by **Google Gemini 2.0 Flash**
- Real-time conversational interface
- Chat history persisted in Firebase Realtime Database
- Typing indicators and message timestamps
- Contextual fitness guidance and advice

### Health Tools
- BMI Calculator with metric and imperial unit support
- BMI category classification: Underweight, Normal, Overweight, Obese
- Personalized health advice based on BMI results

### Resources
- Curated YouTube fitness videos
- Music playlists via YouTube Music
- Spotify playlist integration
- External link launcher for all resources

### App Highlights
- Dark theme with Material Design 3 (purple/pink/teal palette)
- Portrait-only orientation lock
- Smooth animations and page transitions
- Onboarding carousel for first-time users
- Cross-platform: iOS, Android, Web, macOS, Windows, Linux

---

## Screenshots & Screens

| Screen | Description |
|--------|-------------|
| **Onboarding** | 3-page animated introduction carousel |
| **Login** | Email/password and Google Sign-in |
| **Register** | New user account creation with validation |
| **Biometrics** | Collect height, weight, age, gender |
| **Dashboard** | Home screen with greeting, fitness cards, today's workout |
| **Workouts** | Browse and filter workouts by fitness level |
| **Workout Details** | Exercise list with animated GIF demonstrations |
| **Chatbot** | AI fitness assistant powered by Gemini |
| **Progress** | Charts and statistics for weekly activity |
| **BMI Calculator** | Health metric tool with advice |
| **Profile** | View and edit user profile and biometrics |
| **Settings** | App settings, profile navigation, sign-out |
| **Resources** | YouTube videos and music playlists |

---

## Tech Stack

| Category | Technology |
|----------|------------|
| **Framework** | Flutter (Dart 3.7.0+) |
| **Authentication** | Firebase Auth, Google Sign-In |
| **Database** | Cloud Firestore, Firebase Realtime Database |
| **Storage** | Firebase Storage |
| **AI** | Google Generative AI (Gemini 2.0 Flash) |
| **Charts** | fl_chart |
| **UI/Design** | Material Design 3, Google Fonts |
| **Local Storage** | Shared Preferences |
| **Networking** | HTTP, URL Launcher |
| **Image Loading** | Cached Network Image |

---

## Project Structure

```
Fitness-Mobile-Application/
├── lib/
│   ├── core/
│   │   ├── app_theme.dart          # Dark theme configuration (Material Design 3)
│   │   ├── constant.dart           # Color palette and gradient definitions
│   │   ├── helper.dart             # Utility functions (snackbars, BMI helpers)
│   │   └── routes.dart             # Named route definitions
│   ├── models/
│   │   ├── chat_model.dart         # Chat message model
│   │   ├── progress_model.dart     # Progress tracking model
│   │   ├── user_model.dart         # User profile model with BMI calculation
│   │   └── workout_model.dart      # Workout and exercise model
│   ├── seeder/
│   │   ├── fitness_seeder.dart     # General fitness data seeding
│   │   ├── user_seeder.dart        # Sample user data
│   │   └── workout_seeder.dart     # Workout and exercise data with GIF uploads
│   ├── views/
│   │   ├── layout/
│   │   │   ├── layout_screen.dart          # Main bottom navigation shell
│   │   │   └── fitness_buddy_layout.dart   # Alternative layout
│   │   ├── getStart_screen.dart    # Onboarding/welcome screen
│   │   ├── login_screen.dart       # User login
│   │   ├── register_screen.dart    # User registration
│   │   ├── biometric_screen.dart   # Biometric data collection
│   │   ├── dashboard_screen.dart   # Main home/dashboard
│   │   ├── workout_screen.dart     # Workout browser
│   │   ├── workoutdetail_screen.dart # Individual workout details
│   │   ├── chatbot_screen.dart     # AI chatbot interface
│   │   ├── progress_screen.dart    # Progress charts and stats
│   │   ├── bmi_screen.dart         # BMI calculator
│   │   ├── profile_screen.dart     # User profile management
│   │   ├── settings_screen.dart    # App settings
│   │   └── resource_screen.dart    # YouTube and music resources
│   ├── firebase_options.dart       # Firebase platform configuration
│   └── main.dart                   # App entry point
├── assets/
│   ├── icons/
│   │   └── logo.png
│   ├── images/
│   │   ├── onboarding1.jpg
│   │   ├── onboarding2.jpg
│   │   └── onboarding3.jpg
│   ├── gifs/                       # 18 exercise demonstration GIFs
│   │   ├── pushups.gif
│   │   ├── squats.gif
│   │   ├── burpees.gif
│   │   ├── plank.gif
│   │   ├── lunges.gif
│   │   └── [13 more exercises]
│   └── fonts/
│       ├── Poppins-*.ttf           # Regular, Light, Medium, Bold
│       └── PlayfairDisplay.ttf
├── android/                        # Android native configuration
├── ios/                            # iOS native configuration
├── web/                            # Web deployment files
├── pubspec.yaml                    # Flutter dependencies and assets
├── firebase.json                   # Firebase hosting configuration
└── analysis_options.yaml           # Dart lint rules
```

---

## Data Models

### UserModel
```dart
- id: String
- name: String
- email: String
- age: int
- height: double       // in cm
- weight: double       // in kg
- gender: String
- fitnessLevel: String // Beginner | Intermediate | Advanced | Professional
- bmi: double          // calculated from height/weight
```

### WorkoutModel
```dart
- id: String
- name: String
- category: String     // Beginner | Intermediate | Hard
- duration: int        // in minutes
- caloriesBurned: int
- exercises: List<ExerciseModel>
```

### ProgressModel
```dart
- userId: String
- date: DateTime
- workoutMinutes: int
- caloriesBurned: int
- weight: double
```

### ChatMessageModel
```dart
- text: String
- isUser: bool
- timestamp: DateTime
```

---

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart 3.7.0+)
- [Android Studio](https://developer.android.com/studio) or [Xcode](https://developer.apple.com/xcode/) for mobile targets
- A [Firebase](https://firebase.google.com/) project
- A [Google AI Studio](https://aistudio.google.com/) API key for the Gemini chatbot

Verify your Flutter installation:
```bash
flutter doctor
```

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/Nipun23a/Fitness-Mobile-Application.git
   cd Fitness-Mobile-Application
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Set up Firebase** (see [Firebase Setup](#firebase-setup) below).

4. **Add your Gemini API key** in `lib/views/chatbot_screen.dart`:
   ```dart
   final String _apiKey = 'YOUR_GEMINI_API_KEY';
   ```

### Firebase Setup

1. Create a project at [Firebase Console](https://console.firebase.google.com/).
2. Enable the following services:
   - **Authentication** — Email/Password and Google Sign-In
   - **Cloud Firestore** — for user data, workouts, and progress
   - **Realtime Database** — for chat message history
   - **Storage** — for exercise GIFs and media
3. Register your app (iOS and/or Android) and download the config files:
   - Android: `google-services.json` → place in `android/app/`
   - iOS: `GoogleService-Info.plist` → place in `ios/Runner/`
4. Run the FlutterFire CLI to generate `firebase_options.dart`:
   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```

---

## Running the App

**Android:**
```bash
flutter run -d android
```

**iOS:**
```bash
flutter run -d ios
```

**Web:**
```bash
flutter run -d chrome
```

**All available devices:**
```bash
flutter devices
flutter run -d <device-id>
```

**Build for release:**
```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS
flutter build ios --release

# Web
flutter build web --release
```

---

## Configuration

### App Theme

The app uses a dark Material Design 3 theme. Colors are defined in `lib/core/constant.dart`:

| Token | Color | Hex |
|-------|-------|-----|
| Primary | Purple | `#8C52FF` |
| Secondary | Blue | `#5E5CE6` |
| Accent | Pink | `#FF2D55` |
| Highlight | Teal | `#00F5E9` |
| Background | Dark | `#121212` |
| Surface | Dark Gray | `#1E1E1E` |
| Card | Gray | `#2A2A2A` |

### Navigation Routes

Defined in `lib/core/routes.dart`:

| Route | Screen |
|-------|--------|
| `/get-start` | Onboarding |
| `/login` | Login |
| `/register` | Registration |
| `/home` | Dashboard (with bottom nav) |
| `/profile` | User Profile |
| `/workouts` | Workout Browser |
| `/workout-details` | Workout Details |
| `/bmi` | BMI Calculator |
| `/resources` | Resources |
| `/chatbot` | AI Chatbot |
| `/progress` | Progress Tracking |

---

## Dependencies

```yaml
dependencies:
  # Firebase
  firebase_core: ^3.12.1
  firebase_auth: ^5.5.1
  cloud_firestore: ^5.6.5
  firebase_storage: ^12.4.5
  firebase_database: ^11.3.5

  # Authentication
  google_sign_in: ^6.3.0

  # AI
  google_generative_ai: ^0.4.7

  # UI & Charts
  google_fonts: ^6.2.1
  fl_chart: ^0.71.0
  cached_network_image: ^3.4.1
  cupertino_icons: ^1.0.8
  flutter_launcher_icons: ^0.14.3

  # Utilities
  intl: ^0.20.2
  shared_preferences: ^2.5.3
  uuid: ^4.5.1
  http: ^1.3.0
  url_launcher: ^6.3.1
```

---

## Contributing

1. Fork the repository.
2. Create a feature branch: `git checkout -b feature/your-feature-name`
3. Commit your changes: `git commit -m "Add your feature"`
4. Push to the branch: `git push origin feature/your-feature-name`
5. Open a Pull Request.

Please follow the existing code style enforced by `analysis_options.yaml` and run `flutter analyze` before submitting.

---

## License

This project is for educational purposes. See the repository for license details.
