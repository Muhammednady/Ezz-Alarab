import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/presentation/widgets/dotted_line_widget.dart';
import 'package:flutter/material.dart';

class JobsWidget extends StatelessWidget {
  final String image;
  final String jobName;
  final String location;
  final String vendorName;
  final String jobType;
  final String jobLocationType;
  final VoidCallback onPressed;
  const JobsWidget({
    super.key,
    required this.onPressed,
    required this.image,
    required this.jobName,
    required this.location,
    required this.vendorName,
    required this.jobType,
    required this.jobLocationType,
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
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Image.asset(image, height: 100.0, width: 100.0),
            Container(
              height: 90.0,
              width: 90.0,
              decoration: BoxDecoration(
                color: AppColors.lightGrey,
                borderRadius: BorderRadius.circular(16.0),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16.0),
                child: NetworkImageWidget(
                  imageUrl: image,
                  errorColor: AppColors.primaryColor,
                ),
              ),
            ),

            const SizedBox(width: 10.0),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    jobName.length < 18
                        ? jobName
                        : '${jobName.substring(0, 18)}......',
                    style: AppTextStyles.styles18w700,
                  ),
                  const SizedBox(height: 5.0),
                  RichText(
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    text: TextSpan(
                      text:
                          vendorName.length < 8
                              ? vendorName
                              : '${vendorName.substring(0, 8)}...',
                      //  text: vendorName,
                      style: AppTextStyles.styles16w400.copyWith(
                        color: AppColors.black,
                      ),
                      children: [
                        TextSpan(
                          text: "   ",
                          style: AppTextStyles.styles16w400.copyWith(
                            color: AppColors.lightGrey,
                          ),
                        ),
                        TextSpan(
                          // text: '${location.substring(0, 7)}...',
                          text: location,
                          style: AppTextStyles.styles16w400.copyWith(
                            color: AppColors.heavyGrey,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 5.0),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(5.0),
                        decoration: BoxDecoration(
                          color: AppColors.lightGreenColor.withValues(
                            alpha: 0.2,
                          ),
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        child: Row(
                          children: [
                            Container(
                              height: 5.0,
                              width: 5.0,
                              decoration: BoxDecoration(
                                color: AppColors.lightGreenColor,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 5.0),
                            Text(
                              jobType,
                              style: AppTextStyles.styles12w500.copyWith(
                                color: AppColors.lightGreenColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10.0),
                      Container(
                        padding: const EdgeInsets.all(5.0),
                        decoration: BoxDecoration(
                          color: AppColors.amberColor.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        child: Row(
                          children: [
                            Container(
                              height: 5.0,
                              width: 5.0,
                              decoration: BoxDecoration(
                                color: AppColors.amberColor,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 5.0),
                            Text(
                              jobLocationType,
                              style: AppTextStyles.styles12w500.copyWith(
                                color: AppColors.amberColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10.0),
            //const Spacer(),
            // SvgPicture.asset(
            //   AppImages.blackHeart,
            //   colorFilter: ColorFilter.mode(
            //     AppColors.lightGrey,
            //     BlendMode.srcATop,
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
