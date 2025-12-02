import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import '../constants/app_constants.dart';
import 'animations.dart';

class EmptyState extends StatelessWidget {
  final String message;
  final String subMessage;
  final IconData icon;

  const EmptyState({
    super.key,
    required this.message,
    required this.subMessage,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FadeInSlide(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(AppConstants.spacingXl),
              decoration: BoxDecoration(
                color: AppColors.surface,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.1),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Icon(
                icon,
                size: 64,
                color: AppColors.textTertiary,
              ),
            ),
            const SizedBox(height: AppConstants.spacingLg),
            Text(
              message,
              style: GoogleFonts.inter(
                fontSize: AppConstants.fontLg,
                fontWeight: FontWeight.bold,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppConstants.spacingSm),
            Text(
              subMessage,
              style: GoogleFonts.inter(
                fontSize: AppConstants.fontSm,
                color: AppColors.textTertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
