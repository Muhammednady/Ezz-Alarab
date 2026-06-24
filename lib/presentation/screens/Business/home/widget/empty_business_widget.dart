import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/app_images_path.dart';
import 'package:ezzalarab/constants/app_pages_names.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/core/classes/cache_helper.dart';
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:ezzalarab/logic/cubit/edit_profile/edit_profile_cubit.dart';
import 'package:ezzalarab/presentation/widgets/shimmer_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart' show SvgPicture;

class emptyBusinessWidget extends StatelessWidget {
  const emptyBusinessWidget({
    super.key,
    required this.height,
    required this.width,
  });

  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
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
                      crossAxisAlignment: CrossAxisAlignment.start,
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
                            children: [
                              SvgPicture.asset(
                                AppImages.location,
                                height: 18.0,
                                width: 18.0,
                              ),
                              const SizedBox(width: 5.0),
                              Expanded(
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
                                          .copyWith(color: AppColors.white),
                                      overflow: TextOverflow.ellipsis,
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

                IconButton(
                  icon: SvgPicture.asset(
                    AppImages.notification,
                    height: 24.0,
                    width: 24.0,
                  ),
                  onPressed: () {
                    Navigator.of(
                      context,
                    ).pushNamed(AppPagesNames.NOTIFICATIONS);
                  },
                ),
              ],
            ),
          ),
          SliverFillRemaining(
            hasScrollBody: false,
            child: Container(
              height: height * 0.2,
              width: double.infinity,
              color: AppColors.primaryColor,
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 10.0),
                padding: const EdgeInsets.all(15.0),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(16.0),
                    topLeft: Radius.circular(16.0),
                  ),
                ),
                child: Column(
                  spacing: 10.0,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      translateLang(context, "no_bussiness"),
                      style: AppTextStyles.styles18w700,
                    ),
                    Text(
                      textAlign: TextAlign.center,
                      translateLang(context, "dont_'ve_buss_account"),
                      style: AppTextStyles.styles14w400.copyWith(
                        color: Color(0xFF1E1B39),
                      ),
                    ),

                    SvgPicture.asset(
                      AppImages.empty_business,
                      height: 282,
                      width: 282,
                    ),
                    TextButton.icon(
                      style: ButtonStyle(
                        backgroundColor: WidgetStateProperty.all<Color>(
                          AppColors.primaryColor,
                        ),
                        shape: WidgetStatePropertyAll<RoundedRectangleBorder>(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                        ),
                        padding: WidgetStatePropertyAll<EdgeInsetsGeometry>(
                          const EdgeInsets.symmetric(horizontal: 20.0),
                        ),
                        maximumSize: WidgetStatePropertyAll<Size>(
                          Size(double.infinity, 46.0),
                        ),
                        minimumSize: WidgetStatePropertyAll<Size>(
                          Size(double.infinity, 46.0),
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(
                          context,
                        ).pushNamed(AppPagesNames.LISTBUSINESS);
                      },
                      icon: SvgPicture.asset(
                        AppImages.add_circle,
                        // height: 24.0,
                        // width: 24.0,
                      ),
                      label: Text(
                        translateLang(context, "add_yr_business"),
                        style: AppTextStyles.styles14w700.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
