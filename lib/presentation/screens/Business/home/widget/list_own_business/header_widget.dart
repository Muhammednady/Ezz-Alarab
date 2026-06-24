import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/core/functions/translate.dart' show translateLang;
import 'package:flutter/material.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            translateLang(context, "list_bussiness"),
            style: AppTextStyles.styles18w700.copyWith(
              fontFamily: AppTextStyles.ibmArabic,
            ),
          ),
          const SizedBox(height: 10.0),
          Text(
            translateLang(context, "data_to_fill"),
            style: AppTextStyles.styles16w400,
          ),
        ],
      ),
    );
  }
}
