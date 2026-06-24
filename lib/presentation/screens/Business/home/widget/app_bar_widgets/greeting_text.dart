import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/core/classes/cache_helper.dart';
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:flutter/material.dart';

class GreetingText extends StatelessWidget {
  const GreetingText({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "${translateLang(context, "hi")}, ${CacheHelper.getName() ?? translateLang(context, "guest")}",
      style: AppTextStyles.styles14w500.copyWith(
        color: const Color(0xFFCBD5E1),
      ),
    );
  }
}
