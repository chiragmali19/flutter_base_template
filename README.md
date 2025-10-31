# Flutter Base Template

A clean and reusable Flutter base template with best practices, clean architecture, and Material Design. This starter kit is designed to be used for any new Flutter app project.

## 🚀 Features

- ✅ **Clean Architecture**: Well-organized folder structure separating concerns
- ✅ **Light & Dark Themes**: Automatic theme switching based on system settings
- ✅ **Reusable Widgets**: Custom buttons, text fields, loading indicators, and more
- ✅ **Form Validation**: Built-in validators for common inputs
- ✅ **Dialogs & Alerts**: Ready-to-use alert dialogs and confirmation dialogs
- ✅ **Routing System**: Named routes with centralized route management
- ✅ **API Service**: HTTP client with error handling
- ✅ **Local Storage**: SharedPreferences wrapper for data persistence
- ✅ **Helper Functions**: Extensions, date/time helpers, and logger
- ✅ **Type-Safe Constants**: Centralized colors, text styles, strings, and assets
- ✅ **Material Design**: Following Material Design 3 guidelines

## 📁 Project Structure

```
lib/
├── main.dart                      # App entry point
├── core/                          # Core functionality
│   ├── constants/
│   │   ├── app_colors.dart        # Color constants
│   │   ├── app_text_styles.dart   # Text style constants
│   │   ├── app_strings.dart       # String constants
│   │   └── app_assets.dart        # Asset path constants
│   ├── utils/
│   │   ├── validators.dart        # Input validation helpers
│   │   ├── extensions.dart        # Dart extensions
│   │   ├── date_time_helper.dart  # Date/time utilities
│   │   └── app_logger.dart        # Logging utility
│   └── theme/
│       ├── app_theme.dart         # Theme manager
│       ├── light_theme.dart       # Light theme config
│       └── dark_theme.dart        # Dark theme config
├── common/                        # Shared UI components
│   ├── widgets/
│   │   ├── custom_button.dart     # Custom button widget
│   │   ├── custom_text_field.dart # Custom text field widget
│   │   ├── loading_indicator.dart # Loading indicator widget
│   │   └── empty_state.dart       # Empty state widget
│   └── dialogs/
│       ├── custom_alert.dart      # Alert dialog utility
│       └── confirm_dialog.dart    # Confirmation dialog utility
├── data/                          # Data layer
│   ├── models/
│   │   └── user_model.dart        # Example data model
│   ├── services/
│   │   ├── api_service.dart       # API service (HTTP)
│   │   └── local_storage.dart     # Local storage service
│   └── repository/
│       └── user_repository.dart   # Example repository
├── view/                          # UI screens
│   ├── splash/
│   │   └── splash_screen.dart     # Splash screen
│   ├── home/
│   │   └── home_screen.dart       # Home screen
│   └── profile/
│       └── profile_screen.dart    # Profile screen
└── routes/
    └── app_routes.dart            # Route configuration
```

## 🛠️ Getting Started

### Prerequisites

- Flutter SDK (3.9.2 or higher)
- Dart SDK (3.0.0 or higher)

### Installation

1. Clone or download this template:
```bash
git clone <your-repo-url>
cd flutter_base_template
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## 📝 Usage Guide

### Using Custom Widgets

#### CustomButton
```dart
CustomButton(
  text: 'Click Me',
  icon: Icons.check,
  onPressed: () {
    // Handle button press
  },
)

// Outlined button
CustomButton(
  text: 'Cancel',
  isOutlined: true,
  onPressed: () {
    // Handle button press
  },
)
```

#### CustomTextField
```dart
CustomTextField(
  controller: _controller,
  labelText: 'Email',
  hintText: 'Enter your email',
  prefixIcon: Icons.email,
  validator: Validators.validateEmail,
)
```

### Using Dialogs

#### Show Alert
```dart
CustomAlert.showSuccess(
  context: context,
  message: 'Operation successful!',
);

CustomAlert.showError(
  context: context,
  message: 'Something went wrong!',
);
```

#### Show Confirmation
```dart
final confirmed = await ConfirmDialog.show(
  context: context,
  title: 'Delete Item',
  message: 'Are you sure?',
);

if (confirmed) {
  // User confirmed
}
```

### Using Extensions

#### String Extensions
```dart
'hello world'.capitalize(); // 'Hello world'
'hello world'.capitalizeWords(); // 'Hello World'
'example@email.com'.isValidEmail; // true
'Long text...'.truncate(10); // 'Long text...'
```

#### Context Extensions
```dart
context.screenWidth;
context.screenHeight;
context.showSnackBar('Message');
context.showErrorSnackBar('Error message');
context.hideKeyboard();
```

#### Number Extensions
```dart
16.heightBox; // SizedBox with height: 16
24.widthBox;  // SizedBox with width: 24
```

### Navigation

```dart
// Navigate to a screen
Navigator.of(context).pushNamed(AppRoutes.profile);

// Navigate and replace
Navigator.of(context).pushReplacementNamed(AppRoutes.home);

// Go back
Navigator.of(context).pop();
```

### API Service

```dart
final apiService = ApiService();

// GET request
final response = await apiService.get('/users');

// POST request
final response = await apiService.post('/users', data: {
  'name': 'John Doe',
  'email': 'john@example.com',
});

// PUT request
final response = await apiService.put('/users/123', data: {
  'name': 'Jane Doe',
});

// DELETE request
final response = await apiService.delete('/users/123');
```

### Local Storage

```dart
final storage = LocalStorage();

// Save data
await storage.saveString('key', 'value');
await storage.saveInt('count', 42);
await storage.saveBool('isLoggedIn', true);

// Retrieve data
final value = storage.getString('key');
final count = storage.getInt('count');
final isLoggedIn = storage.getBool('isLoggedIn');

// Remove data
await storage.remove('key');

// Clear all
await storage.clear();
```

## 🎨 Theming

The app supports both light and dark themes. You can customize the themes in:
- `lib/core/theme/light_theme.dart`
- `lib/core/theme/dark_theme.dart`

Colors are defined in `lib/core/constants/app_colors.dart` for consistency across the app.

## 🔧 Customization

### Adding a New Screen

1. Create a new file in `lib/view/your_screen/`:
```dart
class YourScreen extends StatelessWidget {
  const YourScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Screen')),
      body: const Center(child: Text('Your Content')),
    );
  }
}
```

2. Add route in `lib/routes/app_routes.dart`:
```dart
static const String yourScreen = '/your-screen';

// In generateRoute method:
case yourScreen:
  return MaterialPageRoute(builder: (_) => const YourScreen());
```

### Adding a New Model

Create a new file in `lib/data/models/`:
```dart
class YourModel {
  final String id;
  final String name;

  YourModel({required this.id, required this.name});

  factory YourModel.fromJson(Map<String, dynamic> json) {
    return YourModel(
      id: json['id'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}
```

## 📦 Dependencies

- [shared_preferences](https://pub.dev/packages/shared_preferences) - Local data persistence
- [http](https://pub.dev/packages/http) - HTTP networking
- [intl](https://pub.dev/packages/intl) - Internationalization and date formatting

## 🤝 Contributing

This is a template project. Feel free to fork and customize it for your needs!

## 📄 License

This project is open source and available for anyone to use as a starting template.

## 🙏 Acknowledgments

Built with Flutter and following Material Design guidelines.

---

**Happy Coding! 🚀**
