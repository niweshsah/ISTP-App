# ISTP - Biodiversity Register

A cross-platform Flutter application for recording and managing biodiversity observations. Capture species data with photos and GPS coordinates to build a comprehensive biodiversity registry.

## Table of Contents

- [Features](#features)
- [Architecture](#architecture)
- [Tech Stack](#tech-stack)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Project Structure](#project-structure)
- [Usage](#usage)
- [License](#license)

## Features

- **Species Documentation**: Record biodiversity entries with names, photographs, and metadata
- **Photo Capture**: Integrated camera functionality for capturing species images
- **GPS Location Tracking**: Automatic geolocation tagging for each observation
- **Offline Storage**: Local data persistence for field use without internet connectivity
- **Cross-Platform Support**: Available on Android, iOS, Linux, macOS, Windows, and Web

## Architecture

This project follows **Clean Architecture** principles with a clear separation of concerns:

```
lib/
├── core/                   # Shared utilities and services
│   ├── error/              # Error handling and failures
│   ├── services/           # Core services (camera, location)
│   └── usecases/           # Base use case definitions
├── features/
│   └── biodiversity/
│       ├── data/           # Data layer (repositories, data sources)
│       ├── domain/         # Business logic (entities, use cases)
│       └── presentation/   # UI layer (BLoC, screens, widgets)
└── injection_container.dart
```

**Key Architectural Patterns:**

- **Domain-Driven Design**: Business logic isolated in the domain layer
- **Repository Pattern**: Abstract data access through repository interfaces
- **BLoC Pattern**: Reactive state management with flutter_bloc
- **Dependency Injection**: Service locator pattern using GetIt

## Tech Stack

| Category | Technology |
|----------|------------|
| Framework | Flutter 3.8+ |
| Language | Dart |
| State Management | flutter_bloc |
| Dependency Injection | get_it |
| Functional Programming | dartz |
| Camera | image_picker |
| Geolocation | geolocator |
| Local Storage | path_provider |

## Prerequisites

- Flutter SDK 3.8.0 or higher
- Dart SDK 3.8.0 or higher
- Android Studio / Xcode (for mobile development)
- A physical device or emulator with camera and location services

## Installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/your-username/istp.git
   cd istp
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Run the application**

   ```bash
   flutter run
   ```

### Platform-Specific Setup

#### Android

Ensure the following permissions are declared in `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.CAMERA"/>
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
```

#### iOS

Add the following keys to `ios/Runner/Info.plist`:

```xml
<key>NSCameraUsageDescription</key>
<string>This app requires camera access to capture species photographs.</string>
<key>NSLocationWhenInUseUsageDescription</key>
<string>This app requires location access to tag observations with GPS coordinates.</string>
```

## Project Structure

```
istp/
├── lib/
│   ├── main.dart                    # Application entry point
│   ├── injection_container.dart     # Dependency injection setup
│   ├── core/
│   │   ├── error/                   # Failure classes and exceptions
│   │   ├── services/                # Camera and location services
│   │   └── usecases/                # Base use case class
│   └── features/
│       └── biodiversity/
│           ├── data/
│           │   ├── datasources/     # Local data source implementations
│           │   └── repositories/    # Repository implementations
│           ├── domain/
│           │   ├── entities/        # Business entities
│           │   ├── repositories/    # Repository interfaces
│           │   └── usecases/        # Application use cases
│           └── presentation/
│               ├── bloc/            # BLoC state management
│               ├── screens/         # UI screens
│               └── widgets/         # Reusable UI components
├── test/                            # Unit and widget tests
├── android/                         # Android platform files
├── ios/                             # iOS platform files
├── linux/                           # Linux platform files
├── macos/                           # macOS platform files
├── web/                             # Web platform files
└── windows/                         # Windows platform files
```

## Usage

1. **Launch the application** on your device or emulator
2. **Add a new entry** by tapping the add button on the home screen
3. **Capture a photo** of the species using the integrated camera
4. **Enter species information** including the name and any relevant details
5. **Save the entry** - GPS coordinates are automatically recorded
6. **Browse entries** from the home screen to view your biodiversity registry

## License

This project is proprietary software. All rights reserved.
