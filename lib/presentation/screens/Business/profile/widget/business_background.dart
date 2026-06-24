import 'dart:io';
import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:flutter/material.dart';

class BusinessBackgroundWidget extends StatelessWidget {
  final File? selectedBackgroundImage;
  final String? currentBackgroundUrl;
  final VoidCallback onTap;

  const BusinessBackgroundWidget({
    Key? key,
    this.selectedBackgroundImage,
    this.currentBackgroundUrl,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          translateLang(context, "business_background"),
          style: AppTextStyles.styles14w700,
        ),
        const SizedBox(height: 10),
        InkWell(
          onTap: onTap,
          child: Container(
            height: 120,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.borderColor),
              borderRadius: BorderRadius.circular(12),
              image:
                  selectedBackgroundImage != null
                      ? DecorationImage(
                        image: FileImage(selectedBackgroundImage!),
                        fit: BoxFit.cover,
                      )
                      : (currentBackgroundUrl != null &&
                              currentBackgroundUrl!.isNotEmpty
                          ? DecorationImage(
                            image: NetworkImage(currentBackgroundUrl!),
                            fit: BoxFit.cover,
                          )
                          : null),
            ),
            child:
                selectedBackgroundImage == null &&
                        (currentBackgroundUrl == null ||
                            currentBackgroundUrl!.isEmpty)
                    ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.cloud_upload_outlined,
                            color: AppColors.borderColor,
                            size: 40,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            translateLang(context, "choose_image_to_upload"),
                            style: AppTextStyles.styles14w500.copyWith(
                              color: AppColors.borderColor,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    )
                    : Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.3),
                          ],
                        ),
                      ),
                      child: Center(
                        child: Icon(Icons.edit, color: Colors.white, size: 30),
                      ),
                    ),
          ),
        ),
      ],
    );
  }
}
