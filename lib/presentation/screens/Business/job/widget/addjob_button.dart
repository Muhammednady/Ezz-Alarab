import 'package:ezzalarab/constants/app_colors.dart' show AppColors;
import 'package:ezzalarab/constants/app_pages_names.dart' show AppPagesNames;
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:flutter/material.dart';

class AddJobButton extends StatelessWidget {
  final VoidCallback? onJobAdded; // يستدعى بعد إضافة وظيفة جديدة بنجاح

  const AddJobButton({Key? key, this.onJobAdded}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2.0, vertical: 8.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          maximumSize: const Size(double.infinity, 50.0),
          minimumSize: const Size(double.infinity, 50.0),
          backgroundColor: AppColors.primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.0),
          ),
        ),
        onPressed: () async {
          final result = await Navigator.pushNamed(
            context,
            AppPagesNames.ADD_NEW_JOB,
          );

          if (result == true && onJobAdded != null) {
            onJobAdded!(); // استدعاء الدالة اللي بتعمل refresh مثلاً
          }
        },
        child: Text(
          translateLang(context, "Add_new_job"),
          style: AppTextStyles.styles16w700.copyWith(color: AppColors.white),
        ),
      ),
    );
  }
}
