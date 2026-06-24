import 'dart:math';

import '../../../constants/app_colors.dart';
import '../../../constants/app_images_path.dart';
import '../../../constants/app_pages_names.dart';
import '../../../constants/text_styles.dart';
import '../../../core/functions/translate.dart';
import '../../widgets/back_btn.dart';
import 'package:flutter/material.dart';
import 'package:svg_flutter/svg_flutter.dart';

class LawyersScreen extends StatelessWidget {
  const LawyersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        leading: AppBackButton(space: 8.0),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 15.0),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      translateLang(context, "lawyers"),
                      style: AppTextStyles.styles18w700.copyWith(
                        fontFamily: AppTextStyles.ibmArabic,
                      ),
                    ),
                    const Spacer(),
                  ],
                ),
                const SizedBox(height: 10.0),
                Text(
                  "More than +100 lawyers  near by you",
                  style: AppTextStyles.styles16w400.copyWith(
                    color: AppColors.hintColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 15.0),
          Expanded(
            child: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24.0),
                  topRight: Radius.circular(24.0),
                ),
                border: Border.all(color: AppColors.borderColor, width: 1.0),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: SingleChildScrollView(
                  child: Column(
                    //spacing: 15.0,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20.0),
                      Text(
                        translateLang(context, "most_lawyers"),
                        style: AppTextStyles.styles18w700,
                      ),
                      const SizedBox(height: 10.0),
                      ...List.generate(
                        8,
                        (index) => LawyerWidget(
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              AppPagesNames.LAWYERS_DETAILS,
                            );
                          },
                          image: "assets/test/street.png",
                          lawyer: "oppenehiemer",
                          verified:
                              Random().nextInt(46) % 2 == 0 ? true : false,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class LawyerWidget extends StatelessWidget {
  final String image;
  final String lawyer;
  final bool verified;

  final VoidCallback onPressed;
  const LawyerWidget({
    super.key,
    required this.image,
    required this.lawyer,

    required this.onPressed,
    required this.verified,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10.0),
        padding: const EdgeInsets.all(15.0),
        decoration: BoxDecoration(
          border: Border.all(width: 1.0, color: AppColors.lightGrey),
          borderRadius: BorderRadius.all(Radius.circular(16.0)),
        ),
        child: Container(
          //color: Colors.amber,
          child: Column(
            spacing: 10.0,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    image,
                    height: 60.0,
                    width: 70.0,
                    fit: BoxFit.fill,
                  ),
                  // SvgPicture.asset(image, height: 90.0, width: 90.0),
                  const SizedBox(width: 10.0),
                  Container(
                    //color: Colors.red,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        const SizedBox(height: 5.0),
                        Row(
                          children: [
                            verified
                                ? SvgPicture.asset(
                                  "assets/svg/green_badge-check.svg",
                                )
                                : SvgPicture.asset(
                                  "assets/svg/amber_badge-check.svg",
                                ),
                            const SizedBox(width: 5.0),
                            verified
                                ? Text(
                                  "Verified",
                                  style: AppTextStyles.styles14w500.copyWith(
                                    color: AppColors.greenColor,
                                  ),
                                )
                                : Text(
                                  "Not Verified",
                                  style: AppTextStyles.styles14w500.copyWith(
                                    color: AppColors.goldenColor,
                                  ),
                                ),
                          ],
                        ),
                        const SizedBox(height: 5.0),
                        Text(lawyer, style: AppTextStyles.styles18w700),
                      ],
                    ),
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: () {},
                    child: SvgPicture.asset(AppImages.rotate),
                  ),
                ],
              ),
              Row(
                children: [
                  const SizedBox(width: 70.0),
                  Expanded(
                    child: Text(
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      "I provide Specials legal consultation in Miami",
                      style: AppTextStyles.styles14w500.copyWith(
                        color: AppColors.lightGrey,
                      ),
                    ),
                  ),
                ],
              ),
              //const SizedBox(height: 5.0),
              Row(
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(AppImages.languages),
                      const SizedBox(width: 5.0),
                      Text(
                        "English-Arabic",
                        style: AppTextStyles.styles14w500.copyWith(
                          color: Color(0xFF1F2A37),
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      SvgPicture.asset(AppImages.court),
                      const SizedBox(width: 5.0),
                      Text(
                        "5-7 experiences in law ",
                        style: AppTextStyles.styles14w500.copyWith(
                          color: Color(0xFF1F2A37),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
