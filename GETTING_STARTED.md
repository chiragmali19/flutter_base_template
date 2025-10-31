# Getting Started with Flutter Base Template

This guide will help you start a new Flutter project using this base template.

## 📋 Prerequisites

Before you begin, ensure you have the following installed:
- Flutter SDK (3.9.2 or higher)
- Dart SDK (3.0.0 or higher)
- A code editor (VS Code, Android Studio, or IntelliJ IDEA)
- Git

## 🚀 Quick Start

### 1. Clone or Download the Template

```bash
# Clone the repository
git clone <repository-url> my_new_app
cd my_new_app
```

Or download and extract the ZIP file.

### 2. Update Package Name

Update the package name throughout the project:

**pubspec.yaml:**
```yaml
name: my_new_app  # Change this
description: "Your app description"
```

**Android (`android/app/build.gradle.kts`):**
```kotlin
namespace = "com.yourcompany.my_new_app"  // Change this
applicationId = "com.yourcompany.my_new_app"  // Change this
```

**iOS (`ios/Runner/Info.plist`):**
Update the bundle identifier.

**lib/main.dart:**
Update import statements if needed.

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Update App Information

**lib/core/constants/app_strings.dart:**
```dart
static const String appName = 'My New App';  // Change this
static const String appVersion = '1.0.0';
```

### 5. Customize Themes

Update colors and styling in:
- `lib/core/constants/app_colors.dart`
- `lib/core/theme/light_theme.dart`
- `lib/core/theme/dark_theme.dart`

### 6. Run the App

```bash
flutter run
```

## 🛠️ Project Structure Overview

```
lib/
├── core/           # Core functionality (constants, utils, themes)
├── common/         # Reusable UI components
├── data/           # Data layer (models, services, repositories)
├── view/           # UI screens
└── routes/         # Navigation configuration
```

## 📝 Next Steps

### Adding a New Screen

1. Create a new folder in `lib/view/`:
```bash
mkdir lib/view/settings
```

2. Create your screen file:
```dart
// lib/view/settings/settings_screen.dart
import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: const Center(child: Text('Settings Screen')),
    );
  }
}
```

3. Add route in `lib/routes/app_routes.dart`:
```dart
static const String settings = '/settings';

// In generateRoute method:
case settings:
  return MaterialPageRoute(builder: (_) => const SettingsScreen());
```

4. Navigate to it:
```dart
Navigator.of(context).pushNamed(AppRoutes.settings);
```

### Adding a New Model

Create a new file in `lib/data/models/`:

```dart
// lib/data/models/product_model.dart
class ProductModel {
  final String id;
  final String name;
  final double price;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      price: json['price'].toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
    };
  }
}
```

### Adding a New Reusable Widget

Create a new file in `lib/common/widgets/`:

```dart
// lib/common/widgets/custom_card.dart
import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;

  const CustomCard({
    super.key,
    required this.child,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: child,
        ),
      ),
    );
  }
}
```

## 🔑 Key Features to Use

### Using Custom Buttons

```dart
CustomButton(
  text: 'Submit',
  icon: Icons.send,
  onPressed: () {
    // Handle action
  },
)
```

### Using Form Validation

```dart
CustomTextField(
  controller: emailController,
  labelText: 'Email',
  prefixIcon: Icons.email,
  validator: Validators.validateEmail,
)
```

### Using Dialogs

```dart
// Show alert
CustomAlert.showSuccess(
  context: context,
  message: 'Success!',
);

// Show confirmation
final confirmed = await ConfirmDialog.show(
  context: context,
  message: 'Are you sure?',
);
```

### Using Local Storage

```dart
final storage = LocalStorage();

// Save data
await storage.saveString('key', 'value');

// Get data
final value = storage.getString('key');
```

### Using API Service

```dart
final apiService = ApiService();

try {
  final response = await apiService.get('/endpoint');
  // Handle response
} catch (e) {
  // Handle error
}
```

## 🧪 Running Tests

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage

# Run specific test file
flutter test test/widget_test.dart
```

## 🔍 Code Quality

```bash
# Analyze code
flutter analyze

# Format code
flutter format .

# Check for outdated packages
flutter pub outdated
```

## 📱 Building for Production

### Android
```bash
flutter build apk --release
# or
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

## 🐛 Troubleshooting

### Issue: Dependencies not resolving
```bash
flutter clean
flutter pub get
```

### Issue: Build errors
```bash
flutter clean
flutter pub cache repair
flutter pub get
```

### Issue: Gradle issues (Android)
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
```

## 📚 Additional Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Documentation](https://dart.dev/guides)
- [Material Design Guidelines](https://m3.material.io/)

## 🤝 Support

If you encounter any issues or have questions, please:
1. Check the README.md for usage examples
2. Review the code comments in each file
3. Refer to Flutter's official documentation

---

**Happy Coding! 🎉**

