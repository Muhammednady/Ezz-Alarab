import '../../constants/app_images_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AppBackButton extends StatelessWidget {
  final double space;
  final double size;
  const AppBackButton({super.key, required this.space, this.size = 20.0});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.maybePop(context);
      },
      child: Padding(
        padding: EdgeInsets.only(left: space, right: space),
        child: SvgPicture.asset(
          AppImages.circledBack,
          width: size,
          height: size,
        ),
        // : Container(
        //   height: 35.0,
        //   width: 35.0,
        //   decoration: BoxDecoration(
        //     color: AppColors.white,
        //     shape: BoxShape.circle,
        //     border: Border.all(width: 1.0, color: Color(0xFFE2E8F0)),
        //   ),
        //   child: Icon(
        //     Icons.keyboard_arrow_right_outlined,
        //     color: AppColors.black,
        //     size: 30.0,
        //     opticalSize: 5.0,
        //     applyTextScaling: true,
        //   ),
        // ),
      ),
    );
  }
}
