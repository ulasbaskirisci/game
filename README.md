# Flut Bird 🐦

A modern Flutter-based endless runner game built with clean architecture principles and senior-level code quality.

## 🎮 Features

- **Endless Runner Gameplay**: Classic Flappy Bird-style gameplay with collision detection
- **Character Store**: Purchase and customize character skins
- **Leaderboard**: Global leaderboard powered by Firebase Firestore
- **User Profiles**: Persistent user data with high score tracking
- **Localization**: Multi-language support (English/Turkish)
- **Monetization**: Google Mobile Ads integration (Banner, Interstitial, Rewarded)
- **Audio System**: Background music and sound effects
- **Modern UI**: Pixel art style with Lottie animations

## 🏗️ Architecture

### Clean Architecture
- **Feature-based structure**: Organized by features (gameplay, mainmenu, leaderboard, etc.)
- **Separation of concerns**: Clear separation between UI, business logic, and data layers
- **MVVM pattern**: Using Stacked framework for state management
- **Dependency injection**: Singleton services with proper initialization

### Project Structure
```
lib/
├── core/              # Core utilities and services
│   ├── constants/    # App-wide constants
│   ├── extension/    # Context extensions
│   ├── models/       # Core data models
│   └── services/     # Logger, Navigation services
├── feature/          # Feature modules
│   ├── gameplay/     # Game logic and components
│   ├── mainmenu/     # Main menu with widgets
│   ├── leaderboard/  # Leaderboard feature
│   ├── settings/     # Settings screen
│   ├── splash/       # Splash screen
│   └── store/        # In-game store
└── product/          # Product-level configurations
    ├── init/         # App initialization
    ├── services/     # Business services
    ├── providers/    # State providers
    └── theme/        # Theming system
```

## 🛠️ Tech Stack

### Core Technologies
- **Flutter**: Cross-platform framework
- **Dart**: Programming language (SDK >=3.1.0)

### State Management
- **Stacked**: MVVM architecture
- **Provider**: Dependency injection and state management

### Game Engine
- **Flame**: 2D game engine for Flutter

### Backend & Services
- **Firebase Core**: Firebase initialization
- **Cloud Firestore**: Database for user data and leaderboard
- **Google Mobile Ads**: Monetization

### UI & Animations
- **Lottie**: Animated UI elements
- **Easy Localization**: Internationalization

### Audio
- **AudioPlayers**: Background music and sound effects

### Utilities
- **Shared Preferences**: Local data persistence
- **URL Launcher**: External link handling

## 📋 Prerequisites

- Flutter SDK >=3.1.0
- Dart SDK >=3.1.0
- Android Studio / Xcode (for mobile development)
- Firebase project setup
- Google Mobile Ads account

## 🚀 Getting Started

### 1. Clone the repository
```bash
git clone https://github.com/ulasbaskirisci/game-start.git
cd game-start
```

### 2. Install dependencies
```bash
flutter pub get
```

### 3. Firebase Setup
- Add your `google-services.json` to `android/app/`
- Add your `GoogleService-Info.plist` to `ios/Runner/`
- Configure Firebase in `lib/firebase_options.dart`

### 4. iOS Setup (macOS only)
```bash
cd ios
pod install
cd ..
```

### 5. Run the app
```bash
flutter run
```

## 🎯 Key Features Implementation

### Error Handling & Logging
- Comprehensive error handling with `LoggerService`
- Stack trace logging for debugging
- User-friendly error messages
- Graceful error recovery

### Code Quality
- Clean code principles
- SOLID principles adherence
- Null safety throughout
- Type-safe implementations
- Comprehensive error handling

### Performance
- Optimized widget tree
- Efficient state management
- Resource management (dispose patterns)
- Memory leak prevention

## 📱 Screenshots

- Splash Screen with initialization
- Main Menu with user stats
- Gameplay with collision detection
- Leaderboard with Firebase integration
- Store with character customization
- Settings with audio controls

## 🔧 Configuration

### Ad Units
Configure your ad unit IDs in `lib/core/constants/string_ads.dart`:
```dart
class AdStrings {
  static const String interstitialAd1 = "your-ad-unit-id";
  static const String bannerAd1 = "your-ad-unit-id";
  static const String rewardedAd1 = "your-ad-unit-id";
}
```

### Localization
Add translations in `assets/lang/`:
- `en-US.json`
- `tr-TR.json`

## 📝 Code Quality

- ✅ No print statements (using LoggerService)
- ✅ Comprehensive error handling
- ✅ Null safety compliance
- ✅ Type-safe implementations
- ✅ Clean architecture
- ✅ Widget extraction
- ✅ Constants management
- ✅ Documentation

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the MIT License.

## 👨‍💻 Author

**Ulas Baskirisci**

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Flame game engine community
- Firebase for backend services
