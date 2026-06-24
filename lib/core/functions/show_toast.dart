import 'package:flutter/material.dart';
import 'package:rename/platform_file_editors/abs_platform_file_editor.dart';
import '../../constants/app_colors.dart';
import 'package:toastification/toastification.dart';

ToastificationItem showToast(context,
        {required String title,
        required String desc,
        required ToastificationType type}) =>
    Toastification().show(
      context: context, // optional if you use ToastificationWrapper
      type: type,
      style: ToastificationStyle.fillColored,
      autoCloseDuration: const Duration(milliseconds: 1300),
      description: RichText(
          text: TextSpan(
              text: desc,
              style: TextStyle(color: AppColors.white, fontSize: 18.0))),
      alignment: Alignment.topRight,
      direction: TextDirection.ltr,
      animationDuration: const Duration(milliseconds: 600),
      animationBuilder: (context, animation, alignment, child) {
        final overlay = Overlay.of(context);
        return SlideTransition(
          position: Tween<Offset>(
                  begin: const Offset(
                    0,
                    0,
                  ),
                  end: const Offset(0, 1))
              .animate(AnimationController(
                  vsync: overlay, duration: const Duration(milliseconds: 600))),
          child: child,
        );
      },
      showIcon: true, // show or hide the icon
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      borderRadius: BorderRadius.circular(12),
      boxShadow: const [
        BoxShadow(
          color: Color(0x07000000),
          blurRadius: 16,
          offset: Offset(0, 16),
          spreadRadius: 0,
        )
      ],
      showProgressBar: false,
      closeOnClick: false,
      pauseOnHover: true,
      dragToClose: true,
      //applyBlurEffect: true,
      callbacks: ToastificationCallbacks(
        onTap: (toastItem) => logger.e('Toast ${toastItem.id} tapped'),
        onCloseButtonTap: (toastItem) =>
            logger.e('Toast ${toastItem.id} close button tapped'),
        onAutoCompleteCompleted: (toastItem) =>
            logger.e('Toast ${toastItem.id} auto complete completed'),
        onDismissed: (toastItem) => logger.e('Toast ${toastItem.id} dismissed'),
      ),
    );
