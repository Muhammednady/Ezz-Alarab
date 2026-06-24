import 'app_colors.dart';
import 'package:flutter/widgets.dart';

abstract class AppTextStyles {
  static const String cairo = 'Cairo';
  static const String ibmArabic = 'IBMArabic';

  static const TextStyle styles16w500 = TextStyle( 
    fontFamily: cairo,
    fontSize: 16.0,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle styles16w700 = TextStyle(
    fontFamily: cairo,
    fontSize: 16.0,
    fontWeight: FontWeight.bold,
    
  );
  static TextStyle styles14w500 = TextStyle(
    fontFamily: cairo,
    fontSize: 14.0,
    color: AppColors.hintColor,
    fontWeight: FontWeight.w500,
  );
    static TextStyle styles14w500Label = TextStyle(
    fontFamily: cairo,
    fontSize: 14.0,
    color: AppColors.black,
    fontWeight: FontWeight.w500,
  );
  static TextStyle styles14w300 = TextStyle(
    fontFamily: cairo,
    fontSize: 14.0,
    color: AppColors.black,
    fontWeight: FontWeight.w300,
  );
  static TextStyle styles14w400 = TextStyle(
    fontFamily: cairo,
    fontSize: 14.0,
    color: AppColors.headerColor,
    fontWeight: FontWeight.w400,
  );
  static TextStyle styles18w500 = TextStyle(
    fontFamily: cairo,
    fontSize: 18.0,
    color: AppColors.black,
    fontWeight: FontWeight.w500,
  );
  static TextStyle styles14w700 = TextStyle(
    fontFamily: cairo,
    fontSize: 14.0,
    color: AppColors.black,
    fontWeight: FontWeight.w700,
  );
  static TextStyle styles12w500 = TextStyle(
    fontFamily: cairo,
    fontSize: 12.0,
    color: AppColors.heavyGrey,
    fontWeight: FontWeight.w500,
  );

  static TextStyle styles10w600 = TextStyle(
    fontFamily: cairo,
    fontSize: 10.0,
    color: AppColors.purpleColor,
    fontWeight: FontWeight.w600,
  );
  static TextStyle styles16w600 = TextStyle(
    fontFamily: cairo,
    fontSize: 16.0,
    color: AppColors.black,
    fontWeight: FontWeight.w600,
  );

  // IBM plus sans Arabic
  static TextStyle styles18w700 = TextStyle(
    fontFamily: ibmArabic,
    fontSize: 18.0,
    color: AppColors.black,
    fontWeight: FontWeight.w700,
  );
    static  TextStyle styles16w400 = TextStyle( 
    fontFamily: ibmArabic,
    fontSize: 16.0,
    color: AppColors.subHeader,
    fontWeight: FontWeight.w400,
  );

   static  TextStyle styles17w400 = TextStyle( 
    fontFamily: cairo,
    fontSize: 17.0,
    color: AppColors.black,
    fontWeight: FontWeight.w400,
  );

  static TextStyle styles15w600 = TextStyle( 
    fontFamily: cairo,
    fontSize: 15.0,
    color: AppColors.hintColor,
    fontWeight: FontWeight.w600,
  );

  
}