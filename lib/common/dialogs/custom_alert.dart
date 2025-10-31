import 'package:flutter/material.dart';
import '../../core/constants/app_strings.dart';

/// Custom alert dialog
class CustomAlert {
  /// Shows a simple alert dialog
  static Future<void> show({
    required BuildContext context,
    String? title,
    required String message,
    String? buttonText,
    VoidCallback? onPressed,
  }) {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: title != null ? Text(title) : null,
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                onPressed?.call();
              },
              child: Text(buttonText ?? AppStrings.ok),
            ),
          ],
        );
      },
    );
  }

  /// Shows a success alert dialog
  static Future<void> showSuccess({
    required BuildContext context,
    String? title,
    required String message,
    VoidCallback? onPressed,
  }) {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.green),
              const SizedBox(width: 8),
              Text(title ?? 'Success'),
            ],
          ),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                onPressed?.call();
              },
              child: const Text(AppStrings.ok),
            ),
          ],
        );
      },
    );
  }

  /// Shows an error alert dialog
  static Future<void> showError({
    required BuildContext context,
    String? title,
    required String message,
    VoidCallback? onPressed,
  }) {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            children: [
              const Icon(Icons.error, color: Colors.red),
              const SizedBox(width: 8),
              Text(title ?? 'Error'),
            ],
          ),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                onPressed?.call();
              },
              child: const Text(AppStrings.ok),
            ),
          ],
        );
      },
    );
  }

  /// Shows a warning alert dialog
  static Future<void> showWarning({
    required BuildContext context,
    String? title,
    required String message,
    VoidCallback? onPressed,
  }) {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            children: [
              const Icon(Icons.warning, color: Colors.orange),
              const SizedBox(width: 8),
              Text(title ?? 'Warning'),
            ],
          ),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                onPressed?.call();
              },
              child: const Text(AppStrings.ok),
            ),
          ],
        );
      },
    );
  }

  /// Shows an info alert dialog
  static Future<void> showInfo({
    required BuildContext context,
    String? title,
    required String message,
    VoidCallback? onPressed,
  }) {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            children: [
              const Icon(Icons.info, color: Colors.blue),
              const SizedBox(width: 8),
              Text(title ?? 'Info'),
            ],
          ),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                onPressed?.call();
              },
              child: const Text(AppStrings.ok),
            ),
          ],
        );
      },
    );
  }
}

