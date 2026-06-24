import '../functions/translate.dart';
// class to check validations in all screens
class Validations {
  static String? validateText({required String? value, required String text}) {
    if (value!.isEmpty) {
      return text;
    }
    return null;
  }

  static String? validateEmail(context, String? value) {
    final regex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    if (value!.isEmpty) {
      return translateLang(context, "email_required");
    } else if (!regex.hasMatch(value)) {
      return translateLang(context, "email_invalid");
    }
    return null;
  }
  

  static String? validatePassword(context, String? value) {
    if (value!.isEmpty) {
      return translateLang(context, "password_required");
    } else if (value.length < 8) {
      return translateLang(context, "password_min_length");
    }
    return null;
  }

  static String? validateConfirmPassword(
      context, String? value, String password) {
    if (value!.isEmpty) {
      return translateLang(context, "confirm_password_required");
    } else if (value.length < 8) {
      return translateLang(context, "password_min_length");
    } else if (value != password) {
      return translateLang(context,"password_mismatch");
    }
    return null;
  }
    static String? validatePhone(context, String? value) {
    if (value!.isEmpty) {
      return translateLang(context, "phone_required");
    }
    // } else if (!regExp.hasMatch(value)) {
    //   return translateLang(context, "msg_plz_enter_correct_phone");
    // }
    return null;
  }
}
