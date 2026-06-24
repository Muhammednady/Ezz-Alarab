import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImageSourcePickerBottomSheet extends StatelessWidget {
  final Function(ImageSource) onSourceSelected;
  final bool showCameraOption;

  const ImageSourcePickerBottomSheet({
    Key? key,
    required this.onSourceSelected,
    this.showCameraOption = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            translateLang(context, "select_image_source"),
            style: AppTextStyles.styles16w700,
          ),
          const SizedBox(height: 20),
          if (showCameraOption)
            ListTile(
              leading: Icon(Icons.camera_alt, color: AppColors.primaryColor),
              title: Text(
                translateLang(context, "camera"),
                style: AppTextStyles.styles14w500,
              ),
              onTap: () {
                Navigator.pop(context);
                onSourceSelected(ImageSource.camera);
              },
            ),
          ListTile(
            leading: Icon(Icons.photo_library, color: AppColors.primaryColor),
            title: Text(
              translateLang(context, "gallery"),
              style: AppTextStyles.styles14w500,
            ),
            onTap: () {
              Navigator.pop(context);
              onSourceSelected(ImageSource.gallery);
            },
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}

// Helper function to show the bottom sheet
void showImageSourcePicker({
  required BuildContext context,
  required Function(ImageSource) onSourceSelected,
  bool showCameraOption = true,
}) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder:
        (context) => ImageSourcePickerBottomSheet(
          onSourceSelected: onSourceSelected,
          showCameraOption: showCameraOption,
        ),
  );
}
