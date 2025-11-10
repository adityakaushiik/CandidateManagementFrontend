import 'package:candidate_management_frontend/src/core/styles/app_styles.dart';
import 'package:flutter/material.dart';

class PageEmptyDataWidget extends StatelessWidget {
  final String title;
  final String? message;
  final IconData icon;

  const PageEmptyDataWidget({
    super.key,
    required this.title,
    this.message,
    this.icon = Icons.inbox,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 64, color: AppColors.secondary),
            const SizedBox(height: 16),
            Text(
              title,
              style: AppTextStyles.titleLarge.copyWith(
                color: AppColors.secondary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message ?? '',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.secondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
