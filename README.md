📱 Flutter BLoC User Management App
•⁠  A production-style Flutter application demonstrating BLoC (Cubit) state management, authentication flow, and user CRUD operations using REST API.
•⁠  ⁠This app demonstrates authentication, API integration, CRUD operations, and proper state handling.

🚀 Features
🔐 Authentication Flow
•⁠  ⁠Splash screen with auto-login check
•⁠  ⁠Get Started screen
•⁠  Login with form validation
•⁠  User ⁠Registration
•⁠  ⁠Token storage using local storage
•⁠  ⁠Logout functionality

👥 User Management
•⁠  Fetch users from REST API
•⁠  ⁠Search users by:
⁠  ⁠•⁠  ⁠First Name
⁠  ⁠•⁠  ⁠Last Name
⁠  ⁠•⁠  ⁠Username
⁠  ⁠•⁠  ⁠Gender
⁠  ⁠•⁠  ⁠Country
•⁠  ⁠Update user
•⁠  ⁠Delete user
•⁠  Loading & error states

🧠 State Management
•⁠  ⁠BLoC (Cubit)
•⁠  ⁠Separate states for:
•⁠  ⁠Loading
•⁠  ⁠Success
•⁠  ⁠Error
•⁠  ⁠Snackbar feedback on success/error

🏗 Architecture
Project follows Clean & Modular Architecture
lib/
 ├── core/
 │   ├── constants/
 │   ├── widgets/
 │   ├── services/
 │   ├── errors/
 │   └── utils/
 │
 ├── modules/
 │   ├── splash/
 │   ├── start/
 │   ├── auth/
 │   │   ├── login/
 │   │   └── register/
 │   ├── user/
 │   │   ├── data_source/
 │   │   ├── model/
 │   │   └── repository/
 │   └── home/
 │
 ├── routes/
 ├── app.dart
 └── main.dart

🌐 API Integration
•⁠  ⁠Centralized api_service
•⁠  ⁠Repository pattern implementation
•⁠  ⁠Remote data source separation
•⁠  ⁠Exception & failure handling


🎯 Technical Highlights
•⁠  ⁠BLoC (Cubit)
•⁠  ⁠Clean folder structure
•⁠  ⁠Reusable widgets
•⁠  ⁠SharedPreferences token storage
•⁠  ⁠Loading UI states
•⁠  ⁠Error handling UI
•⁠  ⁠Empty state handling
•⁠  ⁠Search functionality
•⁠  ⁠Proper navigation routing


🔄 App Flow
•⁠  ⁠Splash screen checks login status
•⁠  ⁠If logged in → Home screen
•⁠  ⁠If not logged in → Get Started
•⁠  ⁠Login / Register
•⁠  ⁠On successful login → User list screen
•⁠  ⁠Update / Delete / Search users
•⁠  ⁠Logout → Back to login


🛠 Tech Stack
•⁠  ⁠Flutter
•⁠  ⁠Dart
•⁠  ⁠BLoC (flutter_bloc)
•⁠  ⁠REST API
•⁠  ⁠SharedPreferences

📦 Dependencies
•⁠  flutter_bloc
•⁠  equatable
•⁠  shared_preferences
•⁠  dio 

📌 Purpose
•⁠  ⁠This project was built to demonstrate:
•⁠  ⁠Real-world BLoC implementation
•⁠  ⁠API integration
•⁠  ⁠Clean Architecture
•⁠  ⁠Production-level folder structure
•⁠  ⁠Proper state handling in Flutter


🛠 Getting Started

1. Clone the repository
git clone https://github.com/mshakirmemon786/Flutter-Crud-with-api-integration-using-bloc-cubit.git
2. Install dependencies
flutter pub get
3. Run the project
flutter run



📸 Screenshots

### Start Screen
![Start Screen](screenshots/start.png)

### Login Screen
![Login Screen](screenshots/login.png)

### Register Screen
![Register Screen](screenshots/register.png)

### User List
![User List](screenshots/user_list.png)

### Update User
![Update User](screenshots/update_user.png)