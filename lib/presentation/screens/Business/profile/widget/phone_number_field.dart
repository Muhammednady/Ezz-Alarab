import 'dart:developer';
import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/core/classes/validations.dart';
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:flutter/material.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';

class PhoneNumberFieldWidget extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final Function(PhoneNumber) onChanged;
  final bool isRequired;

  const PhoneNumberFieldWidget({
    Key? key,
    required this.label,
    required this.controller,
    required this.onChanged,
    this.isRequired = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.styles14w700),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.borderColor),
            borderRadius: BorderRadius.circular(50.0),
          ),
          child: InternationalPhoneNumberInput(
            initialValue: PhoneNumber(isoCode: 'US'),
            textFieldController: controller,
            validator:
                isRequired
                    ? (value) {
                      if (value == null || value.isEmpty) {
                        return translateLang(context, "phone_required");
                      }
                      String digitsOnly = value.replaceAll(RegExp(r'\D'), '');
                      if (digitsOnly.length > 9) {
                        return translateLang(context, "phone_max_12_digits");
                      }
                      return Validations.validatePhone(context, value);
                    }
                    : (value) {
                      if (value != null && value.isNotEmpty) {
                        String digitsOnly = value.replaceAll(RegExp(r'\D'), '');
                        if (digitsOnly.length > 9) {
                          return translateLang(context, "phone_max_12_digits");
                        }
                      }
                      return Validations.validatePhone(context, value);
                    },
            onInputValidated: (bool value) => log('Valid: $value'),
            autoValidateMode: AutovalidateMode.onUserInteraction,
            ignoreBlank: !isRequired,
            onInputChanged: onChanged,
            keyboardType: TextInputType.phone,
            cursorColor: AppColors.black,
            formatInput: true,
            maxLength: 12,
            selectorConfig: const SelectorConfig(
              selectorType: PhoneInputSelectorType.DROPDOWN,
              setSelectorButtonAsPrefixIcon: false,
              showFlags: true,
              trailingSpace: false,
            ),
            inputDecoration: InputDecoration(
              hintText: label,
              border: InputBorder.none,
              hintStyle: AppTextStyles.styles14w500,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 12,
              ),
              counterText: '',
            ),
            textStyle: AppTextStyles.styles14w700,
            selectorTextStyle: AppTextStyles.styles14w700,
          ),
        ),
      ],
    );
  }
}
