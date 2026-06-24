import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_pages_names.dart';
import '../../constants/text_styles.dart';
import '../functions/translate.dart';
import 'cache_helper.dart';

/// Centralized guest mode utilities.
/// Use [isGuest] to check if the current user is not logged in,
/// and [showLoginRequiredDialog] to prompt them.
class GuestModeHelper {
  GuestModeHelper._();

  /// Returns `true` when no auth token is stored (guest browsing).
  static bool isGuest() {
    final token = CacheHelper.userToken;
    return token == null || token.isEmpty;
  }

  /// Shows a polished bottom-sheet prompting the guest to sign in or sign up.
  ///
  /// [message] – optional override for the body text.
  static void showLoginRequiredDialog(
    BuildContext context, {
    String? message,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(24.0, 12.0, 24.0, 32.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Drag handle
              Container(
                height: 4.0,
                width: 40.0,
                margin: const EdgeInsets.only(bottom: 24.0),
                decoration: BoxDecoration(
                  color: AppColors.lightGrey,
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),

              // Lock icon
              Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: AppColors.primaryColor.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.lock_outline_rounded,
                  color: AppColors.primaryColor,
                  size: 32.0,
                ),
              ),
              const SizedBox(height: 16.0),

              // Title
              Text(
                translateLang(context, "login_required"),
                style: AppTextStyles.styles18w700,
              ),
              const SizedBox(height: 8.0),

              // Message
              Text(
                message ??
                    translateLang(context, "login_required_message"),
                textAlign: TextAlign.center,
                style: AppTextStyles.styles14w500.copyWith(
                  color: AppColors.subHeader,
                ),
              ),
              const SizedBox(height: 24.0),

              // Sign In button
              SizedBox(
                width: double.infinity,
                height: 48.0,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).pushNamed(AppPagesNames.LOGIN);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50.0),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    translateLang(context, "sign_in"),
                    style: TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12.0),

              // Sign Up button
              SizedBox(
                width: double.infinity,
                height: 48.0,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).pushNamed(AppPagesNames.SIGNUP);
                  },
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                      color: AppColors.primaryColor,
                      width: 1.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50.0),
                    ),
                  ),
                  child: Text(
                    translateLang(context, "sign_up"),
                    style: TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8.0),

              // Cancel / Dismiss
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(
                  translateLang(context, "cancel"),
                  style: AppTextStyles.styles14w500.copyWith(
                    color: AppColors.headerColor,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
