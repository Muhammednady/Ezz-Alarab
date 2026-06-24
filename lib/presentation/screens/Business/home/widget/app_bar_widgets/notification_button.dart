import 'package:ezzalarab/constants/app_images_path.dart';
import 'package:ezzalarab/constants/app_pages_names.dart';
import 'package:flutter/material.dart';
import 'package:svg_flutter/svg.dart';

class NotificationButton extends StatelessWidget {
  const NotificationButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: SvgPicture.asset(AppImages.notification),
      onPressed:
          () => Navigator.of(context).pushNamed(AppPagesNames.NOTIFICATIONS),
    );
  }
}
