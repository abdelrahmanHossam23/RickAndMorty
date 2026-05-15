# Rick and Morty Flutter App

A robust Flutter application that provides information about the Rick and Morty universe. This app is built to showcase clean architecture principles, state management with `flutter_bloc`, usage of REST APIs, and adaptive UI techniques.

---

## Table of Contents

- [Features](#features)
- [Demo](#demo)
- [Getting Started](#getting-started)
- [Project Structure](#project-structure)
- [Dependencies](#dependencies)
- [Development & Contribution](#development--contribution)
- [Assets](#assets)
- [License](#license)

---

## Features

- List and search Rick and Morty characters.
- View character details (episodes, origin, status, etc).
- Responsive UI with offline support.
- Animations for enhanced UX.
- State management using BLoC pattern.
- Clean code architecture for easy scalability.

---

## Demo

<!-- Insert screenshots or gif demos here if available. For example: -->
<!-- ![App Demo](assets/animations/demo.gif) -->

---

## Getting Started

This project is a Flutter application. To run or build, you'll need the latest version of [Flutter](https://flutter.dev).

### Prerequisites

- Flutter SDK (>=3.7.2)
- Dart SDK (>=3.7.2)
- [Android Studio](https://developer.android.com/studio) or [VS Code](https://code.visualstudio.com/) with Flutter extension.
- Xcode (for iOS development, macOS only)

### Installation

1. **Clone the repository**
   ```sh
   git clone https://github.com/abdelrahmanHossam23/RickAndMorty.git
   cd RickAndMorty
   ```

2. **Install dependencies**
   ```sh
   flutter pub get
   ```

3. **Run the app**
   ```sh
   flutter run
   ```

For more information on Flutter, see the [official documentation](https://docs.flutter.dev/).

---

## Project Structure

```
├── lib/
│   ├── app_router.dart        # Navigation and route management
│   ├── main.dart              # App entry point
│   ├── business_logic/        # State management (Cubits)
│   │   └── cubit/
│   ├── constants/             # App-wide constants
│   │   ├── app_colors.dart
│   │   └── strings.dart
│   ├── data/                  # Data handling (models, repositories, API/web services)
│   │   ├── model/
│   │   ├── repository/
│   │   └── web_services/
│   └── presentation/          # UI code (screens, widgets)
│       ├── screens/
│       └── widgets/
├── assets/
│   ├── animations/
│   └── images/
├── android/                   # Android native code
├── ios/                       # iOS native code
├── test/                      # Unit and widget tests
```

---

## Dependencies

Key packages used:

- `flutter_bloc`: State management via BLoC pattern.
- `dio`: Powerful HTTP client for Dart/Flutter.
- `cached_network_image`: Efficient image loading with caching.
- `flutter_screenutil`: Responsive UI utilities.
- `lottie`, `animated_text_kit`: For advanced animations and text widgets.
- `flutter_offline`: Handles offline scenario gracefully.
- [See full list in `pubspec.yaml`](https://github.com/abdelrahmanHossam23/RickAndMorty/blob/main/pubspec.yaml).

---

## Assets

- Animation and image assets are kept in `assets/animations/` and `assets/images/`.
- You can add or replace launch screen images in `ios/Runner/Assets.xcassets/LaunchImage.imageset`.

---

## Development & Contribution

Pull requests and issues are welcome!

### Recommended workflow

1. Fork this repo and create your feature branch from `main`.
2. Make changes with clear, well-structured commits.
3. Test thoroughly before making a pull request.
4. Open a PR with a meaningful description.

---

## License

[MIT](LICENSE) © Abdelrahman Hossam

---

## Acknowledgements

- [Rick and Morty API](https://rickandmortyapi.com/)
- Flutter and Dart open source community.
