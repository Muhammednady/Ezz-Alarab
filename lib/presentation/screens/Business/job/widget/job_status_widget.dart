import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:flutter/material.dart';

class JobStatusWidget extends StatelessWidget {
  final void Function()? onTap;
  final bool isActive;
  final String title;

  const JobStatusWidget({
    super.key,
    this.onTap,
    required this.isActive,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        margin: const EdgeInsets.symmetric(vertical: 10.0),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primaryColor : AppColors.white,
          borderRadius: BorderRadius.circular(30.0),
        ),
        child: Text(
          title,
          style: AppTextStyles.styles16w500.copyWith(
            color: isActive ? AppColors.white : AppColors.heavyGrey,
          ),
        ),
      ),
    );
  }
}
