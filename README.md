<div align="center">

  # Task Manager
 
**A clean, modern task management app built with Flutter and GetX.**
 
[![Flutter](https://img.shields.io/badge/Flutter-3.13+-02569B?style=flat-square&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.1+-0175C2?style=flat-square&logo=dart&logoColor=white)](https://dart.dev)
[![GetX](https://img.shields.io/badge/State-GetX_4.7-8E44AD?style=flat-square)](https://pub.dev/packages/get)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow?style=flat-square)](LICENSE)
 
[Features](#-features) ·  [Architecture](#-architecture) ·  [Tech Stack](#-tech-stack) · [Getting Started](#-getting-started) · [Project Structure](#-project-structure)
 
</div>

---
 
## ✨ Overview
 
Task Manager lets users create, edit, and track their tasks with secure authentication and REST API sync. It uses a feature-first structure with GetX for reactive state management, dependency injection, and routing.
 
## 🚀 Features
 
| Module | What it includes |
| :-- | :-- |
| 🔐 **Authentication** | Login, signup, email verification, 6-digit OTP, password recovery |
| ✅ **Task Management** | Dashboard, add / edit / delete tasks, task details view |
| 👤 **Profile & Account** | Edit profile, avatar picker, change password, account deletion |
| 💬 **Help & Legal** | FAQ, Privacy Policy, Terms & Conditions (rendered from HTML) |
| 🎬 **Onboarding** | Splash screen and a 3-step onboarding slider |
 
## 🏛️ Architecture
 
The app follows a **feature-first, reactive MVVM** approach:
 
- **Reactive state** – `GetxController` classes expose `Rx` variables, so the UI updates automatically.
- **Dependency injection** – Controllers and services are registered in `InitialBinding`.
- **Secure persistence** – Tokens and credentials are stored with `flutter_secure_storage`.
- **Modular features** – Each feature owns its views, controllers, and models.
  
```mermaid
graph LR
    UI[Views / Widgets] -->|User action| C[GetX Controllers]
    C -->|Updates| S[Rx State]
    S -->|Rebuilds| UI
    C -->|HTTP request| API[REST API]
    C -->|Read / write token| SS[Secure Storage]
```
 
## 🧰 Tech Stack
 
| Category | Package | Purpose |
| :-- | :-- | :-- |
| State & Routing | [`get`](https://pub.dev/packages/get) `^4.7.3` | State management, DI, navigation |
| Networking | [`http`](https://pub.dev/packages/http) `^1.6.0` | REST API calls |
| Storage | [`flutter_secure_storage`](https://pub.dev/packages/flutter_secure_storage) `^11.2.0` | Encrypted token storage |
| Typography | [`google_fonts`](https://pub.dev/packages/google_fonts) `^9.0.0` | Poppins font |
| Media | [`image_picker`](https://pub.dev/packages/image_picker) `^1.2.4` | Profile avatar selection |
| OTP Input | [`pin_code_fields`](https://pub.dev/packages/pin_code_fields) `^10.1.1` | 6-digit verification fields |
| Navigation UI | [`motion_tab_bar_v2`](https://pub.dev/packages/motion_tab_bar_v2) `^3.0.0` | Animated bottom bar |
| Content | [`flutter_easy_faq`](https://pub.dev/packages/flutter_easy_faq), [`flutter_html`](https://pub.dev/packages/flutter_html) | FAQ accordion, HTML policy pages |
| UI Utilities | `gap`, `smooth_page_indicator`, `text_divider`, `flutter_spinkit` | Spacing, indicators, loaders |
 
## 🏁 Getting Started
 
### Prerequisites
 
- Flutter SDK `>=3.13.5 <4.0.0` — [installation guide](https://docs.flutter.dev/get-started/install)
- Android Studio or VS Code with the Flutter & Dart extensions
- An Android emulator (API 24+), iOS simulator, or a physical device
### Installation
 
```bash
# 1. Clone the repository
git clone https://github.com/your-organization/task_manager.git
cd task_manager
 
# 2. Install dependencies
flutter pub get
 
# 3. Check your environment
flutter doctor
 
# 4. Run the app
flutter run
```
 
To run on a specific device:
 
```bash
flutter devices
flutter run -d <device-id>
```
 
### App Icons & Splash Screen
 
```bash
# Generate launcher icons (source: assets/images/app_icon.png)
flutter pub run flutter_launcher_icons:main
 
# Generate native splash screen
flutter pub run flutter_native_splash:create
```
 
### Code Quality
 
```bash
flutter analyze   # static analysis (flutter_lints)
flutter test      # run tests
```
 
## 📁 Project Structure
 
```text
lib/
├── main.dart                 # Entry point
├── app.dart                  # GetMaterialApp, theme & typography
├── initial_binding.dart      # Global dependency injection
│
├── constant/                 # App-wide constants
│   ├── app_assets.dart       #   asset paths
│   ├── app_colors.dart       #   color palette
│   ├── app_constants.dart    #   config flags
│   ├── app_otp_themes.dart   #   OTP field styling
│   ├── app_url.dart          #   API endpoints
│   ├── local_storage.dart    #   secure storage keys
│   └── page_dot.dart         #   onboarding indicators
│
├── utils/                    # Reusable UI components
│   ├── app_button.dart
│   ├── app_input_fields.dart
│   ├── custom_loader.dart
│   ├── custom_text.dart
│   ├── dialog_template.dart
│   ├── header_clipper.dart
│   ├── task_item.dart
│   └── ...
│
└── views/                    # Feature modules (view + controller + model)
    ├── auth_view/            #   login, signup, OTP, recovery
    ├── home_view/            #   dashboard & task list
    ├── add_task_view/        #   create task
    ├── edit_task_view/       #   edit task
    ├── task_details_view/    #   task details & delete
    ├── profile_view/         #   profile hub
    ├── myprofile_view/       #   profile details
    ├── edit_profile_view/    #   edit profile & avatar
    ├── change_password/      #   change password
    ├── account_setting/      #   settings & account deletion
    ├── faq_view/             #   FAQ
    ├── privacy_policy_view/  #   privacy policy
    ├── terms_and_condition_view/  # terms & conditions
    ├── onboarding_view/      #   onboarding slider
    └── splash_view/          #   splash & auth gate
```
 
## 🤝 Contributing
 
Contributions are welcome!
 
1. Fork the repository
2. Create a feature branch: `git checkout -b feature/your-feature`
3. Commit your changes: `git commit -m "Add your feature"`
4. Push the branch: `git push origin feature/your-feature`
5. Open a Pull Request
## 📄 License
 
Distributed under the [MIT License](LICENSE).
 
---
 
<div align="center">
Made with ❤️ using Flutter
 
</div>
 
