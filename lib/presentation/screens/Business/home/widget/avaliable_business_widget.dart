import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:ezzalarab/data/models/business/insights.dart';
import 'package:ezzalarab/data/models/business/stats_data.dart';
import 'package:ezzalarab/presentation/screens/Business/home/widget/dynamic_state_card.dart';
import 'package:ezzalarab/constants/app_images_path.dart';
import 'package:ezzalarab/constants/app_pages_names.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/core/classes/cache_helper.dart';
import 'package:ezzalarab/logic/cubit/edit_profile/edit_profile_cubit.dart';
import 'package:ezzalarab/presentation/widgets/shimmer_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'chart_widgets.dart/chart_widget.dart';

class AvailableBusinessWidget extends StatelessWidget {
  const AvailableBusinessWidget({
    super.key,
    required this.height,
    required this.width,
    required this.insights,
  });

  final double height;
  final double width;
  final InsightsModel insights;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              color: AppColors.primaryColor,
              padding: EdgeInsets.only(
                left: 16.0,
                right: 16.0,
                top: MediaQuery.of(context).padding.top + 10,
                bottom: 16.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: width * 0.07,
                    backgroundColor: AppColors.white,
                    child: CircleAvatar(
                      radius: width * 0.065,
                      backgroundImage:
                          CacheHelper.getAvatar()!.isEmpty
                              ? const AssetImage(AppImages.profileImage)
                              : NetworkImage(CacheHelper.getAvatar()!)
                                  as ImageProvider,
                    ),
                  ),

                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "${translateLang(context, "hi")}, ${CacheHelper.getName() ?? translateLang(context, "guest")}",
                            style: AppTextStyles.styles14w500.copyWith(
                              color: const Color(0xFFCBD5E1),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4.0),
                          InkWell(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                AppPagesNames.services_location,
                                arguments: [0],
                              );
                            },
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                    SvgPicture.asset(
                                    AppImages.location,
                                    height: 18.0,
                                    width: 18.0,
                                    alignment: Alignment.center,
                                  ),
                                  ],)
                                ),
                                const SizedBox(width: 5.0),
                                Expanded(
                                  flex: 3,
                                  child: BlocBuilder<
                                    EditProfileCubit,
                                    EditProfileState
                                  >(
                                    builder: (context, state) {
                                      if (state
                                          is GetCurrentLocationDetailsLoadingState) {
                                        return buildShimmerLoader(
                                          context,
                                          height: 13.0,
                                          width: 70.0,
                                        );
                                      }
                                      if (state
                                          is GetCurrentLocationDetailsSuccessState) {
                                        return Text(
                                          state.position,
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          textAlign: TextAlign.center,
                                          style: AppTextStyles.styles16w500
                                              .copyWith(color: AppColors.white),
                                        );
                                      }

                                      return Text(
                                        translateLang(
                                          context,
                                          "no_location_found",
                                        ),
                                        style: AppTextStyles.styles16w500
                                            .copyWith(
                                              color: AppColors.white,
                                            ),
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.left,
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // IconButton(
                  //   icon: SvgPicture.asset(
                  //     AppImages.notification,
                  //     height: 24.0,
                  //     width: 24.0,
                  //   ),
                  //   onPressed: () {
                  //     Navigator.of(
                  //       context,
                  //     ).pushNamed(AppPagesNames.NOTIFICATIONS);
                  //   },
                  // ),
                ],
              ),
            ),

            Container(
              width: double.infinity,
              color: AppColors.primaryColor,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15.0),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(16.0),
                    topLeft: Radius.circular(16.0),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 10),

                    // Stats Cards
                    DynamicStatsCard(
                      statsData: [
                        StatsData(
                          title: translateLang(context, "total_visitors"),
                          percentage:
                              '${insights.data.views > 0 ? '+' : ''}${insights.data.views.toStringAsFixed(2)}%',
                          isPositive: insights.data.views > 0,
                          icon: Icons.people_outline,
                          iconColor: Colors.blue,
                        ),
                        StatsData(
                          title: translateLang(context, "total_likes"),
                          percentage:
                              '${insights.data.likes > 0 ? '+' : ''}${insights.data.likes.toStringAsFixed(2)}%',
                          isPositive: insights.data.likes > 0,
                          icon: Icons.work_outline,
                          iconColor: Colors.blue,
                        ),
                      ],
                    ),

                    const SizedBox(height: 20.0),

                    // Chart Widget
                    SizedBox(
                      height: 450,
                      child: ChartWidget(
                        chartData: insights.data.averageViews.days,
                      ),
                    ),

                    const SizedBox(height: 30.0),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
