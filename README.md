# 🎯 Quiz App - Flutter Assignment

A beautiful, modern quiz application built with Flutter that features user authentication, interactive quizzes, score tracking, and Firebase integration. This app showcases advanced Flutter development with state management, routing, responsive design, and cloud database integration.

![Flutter](https://img.shields.io/badge/Flutter-3.8.1+-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.8.1+-0175C2?logo=dart)
![Firebase](https://img.shields.io/badge/Firebase-Enabled-FFCA28?logo=firebase)
![License](https://img.shields.io/badge/License-MIT-green)

## 📱 Screenshots

### Authentication Screens

| Login Screen | Sign Up Screen |
|--------------|----------------|
| ![Login Screen](assets/images/login_screen.png) | ![Register Screen](assets/images/register_screen.png) |

### Quiz Flow

| Home Screen | Question Screen |
|-------------|-----------------|
| ![Home Screen](assets/images/home_page_screen.png) | ![Question One](assets/images/question_one_screen.png) |

| Question Two | Result Screen |
|--------------|---------------|
| ![Question Two](assets/images/question_two_screen.png) | ![Result Screen](assets/images/result_screen.png) |

### Firebase Integration

| Firebase Data Collection |
|--------------------------|
| ![Firebase Data](assets/images/firebase_data_collection.png) |

## ✨ Features

### 🔐 Authentication
- **Email/Password Authentication** using Firebase Auth
- Secure user registration with validation
- Login and logout functionality
- Protected routes with GoRouter

### 🎮 Quiz Features
- **Interactive Quiz Interface** with beautiful UI
- Multiple choice questions with instant feedback
- Real-time score tracking
- Progress indicator for quiz completion
- Smooth animations and transitions

### 📊 Score Management
- **Firebase Firestore Integration** for score storage
- Automatic score saving after quiz completion
- User-specific score tracking
- Timestamped score records

### 🎨 UI/UX Design
- **Modern Glassmorphism Design** with gradient backgrounds
- Fully responsive layout (mobile, tablet, desktop)
- Smooth animations and transitions
- Material Design 3 components
- Dark gradient themes for each screen

### 🛠️ Technical Features
- **State Management** using Provider
- **GoRouter** for declarative routing
- **Responsive Design** with breakpoint-based layouts
- **Form Validation** with error handling
- **Clean Architecture** with separated concerns

## 🏗️ Project Structure

```
lib/
├── main.dart                 # App entry point
├── firebase_options.dart     # Firebase configuration
├── models/
│   └── question.dart         # Question data model
├── providers/
│   ├── auth_provider.dart    # Authentication state management
│   └── quiz_provider.dart    # Quiz state management
├── router/
│   └── app_router.dart       # GoRouter configuration
├── screens/
│   ├── login_screen.dart     # Login UI
│   ├── signup_screen.dart    # Registration UI
│   ├── home_screen.dart      # Home/Quiz start screen
│   ├── quiz_screen.dart      # Quiz question screen
│   └── result_screen.dart    # Quiz result screen
├── services/
│   └── score_service.dart    # Firebase score service
└── widgets/
    └── answer_option.dart    # Custom answer option widget
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.8.1 or higher)
- Dart SDK (3.8.1 or higher)
- Firebase account
- Android Studio / VS Code with Flutter extensions
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/asadkspenta/TuteDude_Flutter_Assignment_10.git
   cd TuteDude_Flutter_Assignment_10
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Firebase Setup**

   a. **Create a Firebase Project**
      - Go to [Firebase Console](https://console.firebase.google.com/)
      - Create a new project
      - Enable Authentication (Email/Password)
      - Enable Firestore Database

   b. **Configure Firebase for your platform**
      ```bash
      # Install FlutterFire CLI
      dart pub global activate flutterfire_cli
      
      # Configure Firebase
      flutterfire configure
      ```
      - Select your Firebase project
      - Choose platforms (Android, iOS, Web, Windows)

   c. **Firestore Setup**
      - Create a Firestore database in production/test mode
      - Collection name: `scores`
      - Document fields: `userId`, `name`, `score`, `total`, `createdAt`

4. **Run the app**
   ```bash
   # For Android
   flutter run

   # For iOS
   flutter run -d ios

   # For Web
   flutter run -d chrome

   # For Windows
   flutter run -d windows
   ```

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  provider: ^6.1.2              # State management
  firebase_core: ^3.6.0         # Firebase core
  firebase_auth: ^5.3.1         # Firebase Authentication
  cloud_firestore: ^5.4.4       # Cloud Firestore
  go_router: ^14.3.0            # Declarative routing
```

## 🔧 Configuration

### Firebase Configuration

The app uses `firebase_options.dart` which is automatically generated by FlutterFire CLI. Make sure you have:

1. **Firebase Authentication** enabled with Email/Password provider
2. **Cloud Firestore** database created
3. **Security Rules** configured for Firestore:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /scores/{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

## 🎯 Usage

1. **Sign Up / Login**
   - Launch the app
   - Create a new account or login with existing credentials
   - Enter your name on the home screen

2. **Take Quiz**
   - Click "Start Quiz" button
   - Answer questions by selecting options
   - View instant feedback (correct/incorrect)
   - Progress through all questions

3. **View Results**
   - See your final score
   - Score is automatically saved to Firebase
   - Play again to retake the quiz

## 📱 Supported Platforms

- ✅ Android
- ✅ iOS
- ✅ Web
- ✅ Windows
- ✅ Linux
- ✅ macOS

## 🎨 Design Features

- **Glassmorphism UI**: Modern glass-effect cards with transparency
- **Gradient Backgrounds**: Beautiful gradient themes for each screen
- **Responsive Layout**: Adapts to different screen sizes
- **Smooth Animations**: Animated transitions between screens
- **Material Design 3**: Modern Material Design components

## 🧪 Testing

```bash
# Run tests
flutter test

# Run with coverage
flutter test --coverage
```

## 📝 Assignment Requirements

✅ **Clear Purpose**: Quiz application with authentication  
✅ **Multiple Screens**: Login, Signup, Home, Quiz, Result  
✅ **State Management**: Provider for state management  
✅ **Good UI/UX**: Modern, responsive, and attractive design  
✅ **Form Handling**: Login, signup, and quiz forms with validation  
✅ **Firebase Integration**: Authentication and Firestore database  
✅ **Score Storage**: Scores saved to Firebase with user tracking  

## 🔐 Security

- Passwords are securely hashed by Firebase Auth
- Firestore security rules protect user data
- Authentication required for accessing quiz features
- User-specific score storage

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 👨‍💻 Author

**Asad Kspenta**
- GitHub: [@asadkspenta](https://github.com/asadkspenta)
- Repository: [TuteDude_Flutter_Assignment_10](https://github.com/asadkspenta/TuteDude_Flutter_Assignment_10)

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Firebase for backend services
- Provider package for state management
- GoRouter for declarative routing

## 📞 Support

If you have any questions or issues, please open an issue on GitHub.

---

**Built with ❤️ using Flutter**
