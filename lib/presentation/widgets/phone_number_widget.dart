import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/core/classes/validations.dart';
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

// class PhoneNumberWidget extends StatelessWidget {
//   final TextEditingController phoneNumCtr;
//   final PhoneNumber phoneNumber;
//   final void Function(PhoneNumber) onPhoneNumber;
//   final String? hint;
//   const PhoneNumberWidget({
//     super.key,
//     required this.phoneNumCtr,
//     required this.phoneNumber,
//     required this.onPhoneNumber,
//     this.hint,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(0.0),
//       //height: 46.0,
//       decoration: BoxDecoration(
//         border: Border.all(color: AppColors.borderColor),
//         borderRadius: BorderRadius.circular(50.0),
//       ),
//       child: InternationalPhoneNumberInput(
//         textFieldController: phoneNumCtr,
//         validator: (value) => Validations.validatePhone(context, value),
//         onInputValidated: (bool value) => logger.e(value),
//         autoValidateMode: AutovalidateMode.onUserInteraction,
//         ignoreBlank: true,
//         onInputChanged: onPhoneNumber,
//         onFieldSubmitted: (value) {
//           log(value);
//         },
//         keyboardType: TextInputType.phone,
//         cursorColor: AppColors.black,
//         formatInput: true,
//         selectorConfig: const SelectorConfig(
//           selectorType: PhoneInputSelectorType.DROPDOWN,
//           setSelectorButtonAsPrefixIcon: false,
//           showFlags: true,
//           trailingSpace: false,
//         ),
//         inputDecoration: InputDecoration(
//           hintText: hint ?? "+1 (555) 000-0000",
//           border: InputBorder.none,
//           hintStyle: AppTextStyles.styles14w500,
//           contentPadding: const EdgeInsets.only(left: 5.0, bottom: 16),
//         ),
//         textStyle: AppTextStyles.styles14w500,
//         selectorTextStyle: AppTextStyles.styles14w500,
//       ),
//     );
//   }
// }

class PhoneFormWidget extends StatelessWidget {
  final TextEditingController phonecntroller;

  const PhoneFormWidget({super.key, required this.phonecntroller});
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: phonecntroller,
      //textDirection: TextDirection.ltr,
      textInputAction: TextInputAction.done,
      keyboardType: TextInputType.phone,
      autofillHints: const [AutofillHints.telephoneNumber],
      style: AppTextStyles.styles14w500Label,

      validator: (value) => Validations.validatePhone(context, value),
      decoration: InputDecoration(
        hintText: '(555) 000-0000', // translateLang(context, "phone_#"),
        hintStyle: AppTextStyles.styles14w500,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14.0,
          vertical: 10.0,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50.0),
          borderSide: BorderSide(color: AppColors.borderColor, width: 1.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50.0),
          borderSide: BorderSide(color: AppColors.borderColor, width: 1.0),
        ),
      ),
    );
  }
}

class WebsiteFormWidget extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final String errorText;

  const WebsiteFormWidget({
    super.key,
    required this.controller,
    required this.hint, required this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      textInputAction: TextInputAction.done,
      keyboardType: TextInputType.url,
      style: AppTextStyles.styles14w500Label,
      validator: (value) => Validations.validateText(
        value: value,
        text: translateLang(context, errorText),
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: AppTextStyles.styles14w500,

        // ====== HERE IS THE FIX ======
        prefixIcon: Container(
          alignment: Alignment.center,
          width: 60,
          child: Text(
            "http://",
            textAlign: TextAlign.center,
            style: AppTextStyles.styles14w500.copyWith(
              color: const Color(0xFF667085),
            ),
          ),
        ),
        prefixIconConstraints: const BoxConstraints(
          minWidth: 60,
          minHeight: 0,
        ),
        // ==================================

        suffix: Icon(
          CupertinoIcons.question_circle,
          color: AppColors.borderColor,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14.0,
          vertical: 10.0,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50.0),
          borderSide: BorderSide(color: AppColors.borderColor, width: 1.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50.0),
          borderSide: BorderSide(color: AppColors.borderColor, width: 1.0),
        ),
      ),
    );
  }
}

