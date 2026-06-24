import 'package:ezzalarab/constants/text_styles.dart';
import 'package:flutter/material.dart';
import '../../../constants/app_colors.dart';

class PasswordFormField extends StatelessWidget {
  const PasswordFormField(
      {super.key,
      required this.controller,
      required this.obscureText,
      this.prefixIcon,
      required this.toggleObscureText,
      required this.visibleIcon,
      required this.validate,
      required this.hint,
      this.initialValue,
      this.fingerPrint});
  final TextEditingController controller;
  final String hint;
  final bool obscureText;
  final dynamic prefixIcon;
  final void Function() toggleObscureText;
  final Widget visibleIcon;
  final String? initialValue;
  final String? Function(BuildContext, String?) validate;
  final VoidCallback? fingerPrint;

  @override
  Widget build(BuildContext context) {
    return AutofillGroup(
      child: TextFormField(
        textInputAction: TextInputAction.done,
        autofillHints: [AutofillHints.password],
        initialValue: initialValue,
        controller: controller,
        style: AppTextStyles.styles14w500Label,
        obscureText: obscureText,
        validator: (value) => validate(context, value),
        decoration: InputDecoration(
          isDense: true,
          prefixIcon: prefixIcon == null
              ? null
              : IconButton(
                  icon: prefixIcon is IconData
                      ? Icon(
                          prefixIcon,
                          size: 25,
                        )
                      : Image.asset(
                          prefixIcon,
                          width: 25,
                          height: 25,
                          fit: BoxFit.cover,
                        ),
                  onPressed: fingerPrint,
                ),
          prefixIconColor: AppColors.borderColor,
          suffixIcon: IconButton(
            onPressed: toggleObscureText,
            icon: visibleIcon,
          ),
          hintText: hint,
          hintStyle: AppTextStyles.styles14w500,
          filled: true,
          fillColor: AppColors.white,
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
        keyboardType: TextInputType.visiblePassword,
      ),
    );
  }
}
