import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/constants.dart';
import '../../utils/auth_service.dart';
import '../../config/routes.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Profile Header
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(AppDimensions.paddingLarge),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                    child: const Icon(
                      Icons.person,
                      size: 40,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Komal Uniform',
                          style: AppTextStyles.heading3,
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'komaluniforms@gmail.com',
                          style: AppTextStyles.body2,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Get.back(),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Menu Items
            _buildMenuItem(
              icon: Icons.person_outline,
              title: 'Profile',
              onTap: () {
                Get.back();
                // Get.toNamed('/profile-edit');
              },
            ),
            _buildMenuItem(
              icon: Icons.star_border,
              title: 'Promotional Assets',
              onTap: () {},
            ),
            _buildMenuItem(
              icon: Icons.book_outlined,
              title: 'Catalogues',
              onTap: () {
                Get.back();
                // Get.toNamed('/catalogues');
              },
            ),
            _buildMenuItem(
              icon: Icons.shield_outlined,
              title: 'Change SC',
              onTap: () {},
            ),

            const Spacer(),

            // Bottom Actions
            _buildMenuItem(
              icon: Icons.logout,
              title: 'Logout',
              textColor: AppColors.error,
              onTap: () {
                _showLogoutDialog();
              },
            ),
            _buildMenuItem(
              icon: Icons.delete_outline,
              title: 'Delete Account',
              textColor: AppColors.error,
              onTap: () {
                _showDeleteAccountDialog();
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color? textColor,
  }) {
    return Container(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 1),
      child: ListTile(
        leading: Icon(icon, color: textColor ?? AppColors.textPrimary),
        title: Text(
          title,
          style: AppTextStyles.body1.copyWith(color: textColor),
        ),
        onTap: onTap,
      ),
    );
  }

  void _showLogoutDialog() {
    Get.dialog(
      AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          TextButton(
            onPressed: () async {
              // Clear token from local storage
              await AuthService.removeToken();
              Get.back(); // Close dialog
              Get.offAllNamed(AppRoutes.login); // Navigate to login
            },
            child: const Text(
              'Logout',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  void _showDeleteAccountDialog() {
    Get.dialog(
      AlertDialog(
        title: const Text('Delete Account'),
        content: const Text(
          'Are you sure you want to delete your account? This action cannot be undone.',
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              Get.back();
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }
}
