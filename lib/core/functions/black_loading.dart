import '../../constants/text_styles.dart';
import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

Future showLoadingDialogue(dynamic context, {String? text}) => showDialog(
  context: context,
  barrierDismissible: false,
  builder:
      (context) => AlertDialog(
        contentPadding: const EdgeInsets.all(30),
        backgroundColor: AppColors.white,
        content: Row(
          children: [
            CircularProgressIndicator(color: AppColors.primaryColor),
            const SizedBox(width: 10.0),
            Text(
              textAlign: TextAlign.center,
              text ?? ' Loading.....',
              style: AppTextStyles.styles14w500,
            ),
          ],
        ),
      ),
);
