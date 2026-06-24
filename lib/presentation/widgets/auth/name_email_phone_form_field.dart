
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:flutter/material.dart';
import '../../../constants/app_colors.dart';

class EmailFormField extends StatelessWidget {
  const EmailFormField(
      {super.key,
      required this.controller,
      required this.inputType,
      this.prefixIcon,
      this.hint,
      required this.validate,
      this.initialValue});
  final TextEditingController controller;
  final TextInputType inputType;
  final IconData? prefixIcon;
  final String? hint;
  final String? Function(BuildContext, String?) validate;
  final String? initialValue;

  @override
  Widget build(BuildContext context) {
    return AutofillGroup(
      child: TextFormField(
        autofillHints: [
          AutofillHints.email,
        ],
        textInputAction: TextInputAction.done,
        cursorColor: AppColors.primaryColor,
        initialValue: initialValue,
        style: AppTextStyles.styles14w500Label,
        controller: controller,
        validator: (value) => validate(context, value),
        decoration: InputDecoration(
          prefixIcon: prefixIcon == null
              ? null
              : Icon(
                  prefixIcon,
                  size: 25,
                ),
          prefixIconColor: AppColors.borderColor,
          hintStyle: AppTextStyles.styles14w500,
          filled: true,
          fillColor: AppColors.white,
          hintText: hint,
          labelStyle: AppTextStyles.styles14w500Label,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
          border: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.borderColor),
            borderRadius: const BorderRadius.all(Radius.circular(16.0)),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.borderColor),
            borderRadius: const BorderRadius.all(Radius.circular(16.0)),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.primaryColor),
            borderRadius: const BorderRadius.all(Radius.circular(16.0)),
          ),
        ),
      ),
    );
  }
}
