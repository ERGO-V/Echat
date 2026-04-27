# echat_frontend

## Project Overview

**echat_frontend** is a Flutter application designed as the frontend for a chat or communication platform. The project is currently in its early stages of development, with the initial structure and a basic login page in place.

### Key Technologies & Libraries

*   **Framework:** Flutter (SDK: `^3.11.4`)
*   **State Management & Routing:** [GetX (`get`)](https://pub.dev/packages/get) - Used for reactive state management, navigation, and dependency injection.
*   **Screen Adaptation:** [flutter_screenutil](https://pub.dev/packages/flutter_screenutil) - Used to adapt UI to different screen sizes and fonts. The design size is currently set to 375x812.
*   **Networking:** [Dio (`dio`)](https://pub.dev/packages/dio) - A powerful HTTP client for Dart, intended for future backend integration.

## Architecture & Directory Structure

*   **`lib/main.dart`**: The entry point of the application. It initializes `ScreenUtil` and sets up `GetMaterialApp` as the root widget, establishing `LoginPage` as the initial view.
*   **`lib/pages/`**: Contains the UI and logic for different screens of the app, organized by feature.
    *   **`lib/pages/login/`**: Contains the authentication UI.
        *   `login_view.dart`: A `StatefulWidget` containing the UI for the login screen.
        *   `login_controller.dart`: Intended for GetX controller logic separating business logic from the UI (currently empty but indicates architectural intent).

## Building and Running

Ensure you have the Flutter SDK installed and configured.

*   **Run the app:**
    ```bash
    flutter run
    ```
*   **Get dependencies:**
    ```bash
    flutter pub get
    ```
*   **Run tests:**
    ```bash
    flutter test
    ```
*   **Build APK (Android):**
    ```bash
    flutter build apk
    ```
*   **Build iOS (requires macOS):**
    ```bash
    flutter build ios
    ```

## Development Conventions

*   **UI/Logic Separation:** The project structure (`pages/login/login_view.dart` and `login_controller.dart`) strongly suggests following the GetX pattern of separating UI components (Views) from business logic and state management (Controllers).
*   **Screen Adaptation:** Always use `flutter_screenutil` extensions (like `.w`, `.h`, `.sp`) for sizes, padding, and fonts to ensure the UI scales correctly across devices.
*   **Linting:** The project uses `flutter_lints`. Ensure your code adheres to these recommended Dart coding practices.
