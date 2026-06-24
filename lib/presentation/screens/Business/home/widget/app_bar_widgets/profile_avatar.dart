import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/app_images_path.dart';
import 'package:ezzalarab/core/classes/cache_helper.dart';
import 'package:flutter/material.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key, required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    final avatar = CacheHelper.getAvatar();

    return CircleAvatar(
      radius: width * 0.07,
      backgroundColor: AppColors.white,
      child: CircleAvatar(
        radius: width * 0.08,
        backgroundImage:
            (avatar == null || avatar.isEmpty)
                ? AssetImage(AppImages.profileImage)
                : NetworkImage(avatar),
      ),
    );
  }
}
