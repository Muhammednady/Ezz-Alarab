import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/app_images_path.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DropDownBtnWidget<T> extends StatelessWidget {
  final T value;
  final List<DropdownMenuItem<T>> items;
  final void Function(T?) onChanged;

  const DropDownBtnWidget(
      {super.key,
      required this.value,
      required this.items,
      required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 10.0),
      decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(50.0),
          border: Border.all(width: 1.0, color: AppColors.borderColor)),
      child: Row(
        children: [
          Expanded(
            child: DropdownButton<T>(
              underline: const SizedBox(),
              menuMaxHeight: 300.0,
              dropdownColor: AppColors.white,
              borderRadius: BorderRadius.circular(12.0),
              items: items,
              value: value,
              style: AppTextStyles.styles14w400,
              icon: const SizedBox.shrink(),
              onChanged: onChanged,
            ),
          ),
          SvgPicture.asset(AppImages.belowArrow)
        ],
      ),
    );
  }
}
