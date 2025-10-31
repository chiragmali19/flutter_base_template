import 'package:flutter/material.dart';
import '../../core/constants/app_strings.dart';

/// Confirmation dialog
class ConfirmDialog {
  /// Shows a confirmation dialog and returns true if confirmed
  static Future<bool> show({
    required BuildContext context,
    String? title,
    required String message,
    String? confirmText,
    String? cancelText,
    bool isDangerous = false,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: title != null ? Text(title) : null,
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(cancelText ?? AppStrings.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: isDangerous
                  ? TextButton.styleFrom(
                      foregroundColor: Colors.red,
                    )
                  : null,
              child: Text(confirmText ?? AppStrings.confirm),
            ),
          ],
        );
      },
    );

    return result ?? false;
  }

  /// Shows a delete confirmation dialog
  static Future<bool> showDelete({
    required BuildContext context,
    String? title,
    String? message,
  }) {
    return show(
      context: context,
      title: title ?? 'Delete',
      message: message ?? AppStrings.deleteConfirmation,
      confirmText: AppStrings.delete,
      cancelText: AppStrings.cancel,
      isDangerous: true,
    );
  }

  /// Shows a custom confirmation dialog with icon
  static Future<bool> showWithIcon({
    required BuildContext context,
    required IconData icon,
    Color? iconColor,
    String? title,
    required String message,
    String? confirmText,
    String? cancelText,
    bool isDangerous = false,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: title != null
              ? Row(
                  children: [
                    Icon(icon, color: iconColor),
                    const SizedBox(width: 8),
                    Text(title),
                  ],
                )
              : null,
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(cancelText ?? AppStrings.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: isDangerous
                  ? TextButton.styleFrom(
                      foregroundColor: Colors.red,
                    )
                  : null,
              child: Text(confirmText ?? AppStrings.confirm),
            ),
          ],
        );
      },
    );

    return result ?? false;
  }

  /// Shows a loading dialog
  static void showLoading(BuildContext context, {String? message}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return PopScope(
          canPop: false,
          child: AlertDialog(
            content: Row(
              children: [
                const CircularProgressIndicator(),
                const SizedBox(width: 16),
                Text(message ?? AppStrings.loadingMessage),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Hides the loading dialog
  static void hideLoading(BuildContext context) {
    Navigator.of(context).pop();
  }
}

