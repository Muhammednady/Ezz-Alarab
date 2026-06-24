import 'package:ezzalarab/core/classes/validations.dart';
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:flutter/material.dart';

class FormFieldConfig {
  final String labelKey;
  final String hintKey;
  final TextInputType? keyboardType;
  final String? Function(BuildContext, String?)? validator;
  final int? maxLines;
  final Widget? suffixIcon;

  FormFieldConfig({
    required this.labelKey,
    required this.hintKey,
    this.keyboardType,
    this.validator,
    this.maxLines,
    this.suffixIcon,
  });
}

class ProfileFormConfig {
  static FormFieldConfig businessName(BuildContext context) => FormFieldConfig(
    labelKey: "business_name",
    hintKey: "your_business_name",
    validator:
        (ctx, value) => Validations.validateText(
          value: value,
          text: translateLang(ctx, "business_name_required"),
        ),
  );

  static FormFieldConfig email(BuildContext context) => FormFieldConfig(
    labelKey: "business_email",
    hintKey: "your_email",
    keyboardType: TextInputType.emailAddress,
    validator: (ctx, value) {
      if (value == null || value.isEmpty) {
        return translateLang(ctx, "email_required");
      }
      if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
        return translateLang(ctx, "invalid_email");
      }
      return null;
    },
  );

  static FormFieldConfig description(BuildContext context) => FormFieldConfig(
    labelKey: "description",
    hintKey: "business_description",
    maxLines: 3,
    validator:
        (ctx, value) => Validations.validateText(
          value: value,
          text: translateLang(ctx, "description_required"),
        ),
  );

  static FormFieldConfig address(BuildContext context) => FormFieldConfig(
    labelKey: "business_address",
    hintKey: "your_business_address",
    keyboardType: TextInputType.streetAddress,
    validator:
        (ctx, value) => Validations.validateText(
          value: value,
          text: translateLang(ctx, "address_required"),
        ),
    suffixIcon: Icon(Icons.help_outline, color: Colors.grey, size: 20),
  );

  static FormFieldConfig experience(BuildContext context) => FormFieldConfig(
    labelKey: "total_years_experience",
    hintKey: "enter_years",
    keyboardType: TextInputType.number,
    validator: (ctx, value) {
      if (value == null || value.isEmpty) {
        return translateLang(ctx, "experience_required");
      }
      if (int.tryParse(value) == null) {
        return translateLang(ctx, "invalid_number");
      }
      return null;
    },
  );
}

class UrlFieldConfig {
  final String labelKey;
  final String hint;
  final String? Function(BuildContext, String?)? validator;

  UrlFieldConfig({required this.labelKey, required this.hint, this.validator});
}

class ProfileUrlFieldsConfig {
  static UrlFieldConfig website(BuildContext context) => UrlFieldConfig(
    labelKey: "website",
    hint: "www.website.com",
    validator: (ctx, value) {
      if (value == null || value.isEmpty) {
        return translateLang(ctx, "website_required");
      }
      return null;
    },
  );

  static UrlFieldConfig facebook(BuildContext context) => UrlFieldConfig(
    labelKey: "facebook",
    hint: "www.Facebook.com",
    validator: (ctx, value) {
      if (value == null || value.isEmpty) {
        return translateLang(ctx, "facebook_required");
      }
      return null;
    },
  );

  static UrlFieldConfig instagram(BuildContext context) => UrlFieldConfig(
    labelKey: "instagram",
    hint: "www.Instagram.com",
    validator: (ctx, value) {
      if (value == null || value.isEmpty) {
        return translateLang(ctx, "instagram_required");
      }
      return null;
    },
  );
}
