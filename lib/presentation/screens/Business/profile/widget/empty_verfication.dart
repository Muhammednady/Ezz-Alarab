import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:flutter/material.dart';

class EmptyVerfication extends StatelessWidget {
  const EmptyVerfication({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            translateLang(context, "Coming_soon"),
            style: AppTextStyles.styles18w700.copyWith(
              color: AppColors.primaryColor,
              fontSize: 24,
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Text(
              translateLang(context, "will_open"),
              textAlign: TextAlign.center,
              style: AppTextStyles.styles16w400,
            ),
          ),
          SizedBox(height: 10),
          Image.asset(
            "assets/images/emptyVerfication.png",
            height: 250,
            width: 250,
          ),
        ],
      ),
    );
  }
}
