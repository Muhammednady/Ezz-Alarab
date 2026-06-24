import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showSuccessSnackBar(context, {required String text}) =>
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 10),
      behavior: SnackBarBehavior.floating,
      elevation: 5.0,
      content: Text(
        text,
        style: Theme.of(context)
            .textTheme
            .headlineMedium!
            .copyWith(color: AppColors.primaryColor),
      ),
      backgroundColor: AppColors.primaryColor,
    ));

ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showErrorSnackBar(context, {required String text}) =>
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 10),
      behavior: SnackBarBehavior.floating,
      elevation: 5.0,
      content: Text(
        text,
        style: Theme.of(context)
            .textTheme
            .headlineMedium!
            .copyWith(color: AppColors.primaryColor),
      ),
      backgroundColor: AppColors.primaryColor,
    ));

ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showGeneralSnackBar(context,
        {required Widget widget, Color color = Colors.black}) =>
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      behavior: SnackBarBehavior.floating,
      elevation: 5.0,
      content: widget,
      backgroundColor: color,
    ));
