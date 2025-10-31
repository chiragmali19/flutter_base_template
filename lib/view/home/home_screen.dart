import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/utils/extensions.dart';
import '../../common/widgets/custom_button.dart';
import '../../common/dialogs/custom_alert.dart';
import '../../common/dialogs/confirm_dialog.dart';
import '../../routes/app_routes.dart';

/// Home screen
/// Main landing screen after splash
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.home),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.of(context).pushNamed(AppRoutes.profile);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Welcome Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.welcomeMessage,
                      style: AppTextStyles.heading3,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'This is a clean and reusable Flutter base template with best practices.',
                      style: AppTextStyles.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Features Section
            Text(
              'Features',
              style: AppTextStyles.heading4,
            ),
            const SizedBox(height: 12),

            // Feature Cards
            _buildFeatureCard(
              icon: Icons.palette,
              title: 'Light & Dark Themes',
              description: 'Automatic theme switching based on system settings',
            ),
            const SizedBox(height: 12),
            _buildFeatureCard(
              icon: Icons.widgets,
              title: 'Reusable Widgets',
              description: 'Custom buttons, text fields, and more',
            ),
            const SizedBox(height: 12),
            _buildFeatureCard(
              icon: Icons.folder_outlined,
              title: 'Clean Architecture',
              description: 'Well-organized folder structure',
            ),
            const SizedBox(height: 12),
            _buildFeatureCard(
              icon: Icons.code,
              title: 'Best Practices',
              description: 'Following Flutter best practices',
            ),

            const SizedBox(height: 24),

            // Demo Buttons Section
            Text(
              'Demo Actions',
              style: AppTextStyles.heading4,
            ),
            const SizedBox(height: 12),

            // Primary Button
            CustomButton(
              text: 'Show Success Alert',
              icon: Icons.check_circle,
              onPressed: () {
                CustomAlert.showSuccess(
                  context: context,
                  message: AppStrings.successMessage,
                );
              },
            ),

            const SizedBox(height: 12),

            // Outlined Button
            CustomButton(
              text: 'Show Confirm Dialog',
              icon: Icons.question_mark,
              isOutlined: true,
              onPressed: () async {
                final confirmed = await ConfirmDialog.show(
                  context: context,
                  title: 'Confirmation',
                  message: 'Do you want to proceed?',
                );
                if (confirmed && context.mounted) {
                  context.showSnackBar('Confirmed!');
                }
              },
            ),

            const SizedBox(height: 12),

            // Error Button
            CustomButton(
              text: 'Show Error Alert',
              icon: Icons.error,
              backgroundColor: AppColors.error,
              onPressed: () {
                CustomAlert.showError(
                  context: context,
                  message: AppStrings.errorMessage,
                );
              },
            ),

            const SizedBox(height: 12),

            // Info Button
            CustomButton(
              text: 'Show Info',
              icon: Icons.info,
              backgroundColor: AppColors.info,
              onPressed: () {
                CustomAlert.showInfo(
                  context: context,
                  message: 'This is an informational message.',
                );
              },
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: AppColors.primary,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.heading4,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: AppTextStyles.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

