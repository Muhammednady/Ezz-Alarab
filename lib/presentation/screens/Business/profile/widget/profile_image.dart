import 'dart:io';
import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/app_images_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ProfileImageWidget extends StatelessWidget {
  final File? selectedImage;
  final String? currentImageUrl;
  final VoidCallback onTap;

  const ProfileImageWidget({
    Key? key,
    this.selectedImage,
    this.currentImageUrl,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          Container(
            height: 100.0,
            width: 100.0,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.borderColor, width: 2),
            ),
            child: ClipOval(
              child:
                  selectedImage != null
                      ? Image.file(selectedImage!, fit: BoxFit.cover)
                      : (currentImageUrl != null && currentImageUrl!.isNotEmpty
                          ? FadeInImage(
                            placeholder: const AssetImage(
                              "assets/images/load_image.png",
                            ),
                            image: NetworkImage(currentImageUrl!),
                            fit: BoxFit.cover,
                            imageErrorBuilder:
                                (context, error, stackTrace) => Icon(
                                  Icons.business,
                                  size: 50,
                                  color: AppColors.primaryColor,
                                ),
                          )
                          : Image.asset(
                            AppImages.profileImage,
                            fit: BoxFit.cover,
                          )),
            ),
          ),
          InkWell(
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: SvgPicture.asset(
                AppImages.camera,
                height: 20.0,
                width: 20.0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
