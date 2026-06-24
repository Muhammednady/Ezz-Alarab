import '../../constants/app_colors.dart';
import '../../constants/app_images_path.dart';
import '../../constants/app_pages_names.dart';
import '../../constants/text_styles.dart';
import '../../core/classes/cache_helper.dart';
import '../../core/functions/translate.dart';
import '../../logic/cubit/edit_profile/edit_profile_cubit.dart';
import '../widgets/shimmer_loader.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class AddBusinessScreen extends StatefulWidget {
  const AddBusinessScreen({super.key});

  @override
  State<AddBusinessScreen> createState() => _AddBusinessScreenState();
}

class _AddBusinessScreenState extends State<AddBusinessScreen> {
  @override
  Widget build(BuildContext context) {
    final businessType = ModalRoute.settingsOf(context)!.arguments;
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: height * 0.12,
            leading: SizedBox.shrink(),
            backgroundColor: AppColors.primaryColor,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                height: height * 0.2,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(AppImages.pattern),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15.0,
                    vertical: 20.0,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            CircleAvatar(
                              radius: width * 0.075,
                              backgroundColor: AppColors.white,
                              child: CircleAvatar(
                                radius: width * 0.07,
                                backgroundImage:
                                    CacheHelper.getAvatar()!.isEmpty
                                        ? AssetImage(AppImages.profileImage)
                                        : NetworkImage(
                                          CacheHelper.getAvatar()!,
                                        ),
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10.0,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text(
                                      textAlign: TextAlign.center,
                                      "${translateLang(context, "hi")}, ${CacheHelper.getName() ?? translateLang(context, "guest")}",
                                      style: AppTextStyles.styles14w500
                                          .copyWith(color: Color(0xFFCBD5E1)),
                                    ),
                                    //const SizedBox(height: 2.0),
                                    InkWell(
                                      onTap: () {
                                        Navigator.pushNamed(
                                          context,
                                          AppPagesNames.services_location,
                                        );
                                      },
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          SvgPicture.asset(
                                            AppImages.location,
                                            height: 20.0,
                                            width: 20.0,
                                          ),
                                          const SizedBox(width: 5.0),
                                          Flexible(
                                            child: BlocBuilder<
                                              EditProfileCubit,
                                              EditProfileState
                                            >(
                                              builder: (context, state) {
                                                if (state
                                                    is GetCurrentLocationDetailsLoadingState) {
                                                  //return LinearProgressIndicator();
                                                  return buildShimmerLoader(
                                                    context,
                                                    height: 13.0,
                                                    width: 70.0,
                                                  );
                                                }
                                                if (state
                                                    is GetCurrentLocationDetailsSuccessState) {
                                                  return Text(
                                                    textAlign: TextAlign.center,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    maxLines: 1,
                                                    state.position,
                                                    style: AppTextStyles
                                                        .styles16w500
                                                        .copyWith(
                                                          color:
                                                              AppColors.white,
                                                        ),
                                                  );
                                                }

                                                return Text(
                                                  translateLang(
                                                    context,
                                                    "no_location_found",
                                                  ),
                                                  style: AppTextStyles
                                                      .styles16w500
                                                      .copyWith(
                                                        color: AppColors.white,
                                                      ),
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
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              width: double.infinity,
              //height: height * 0.2,
              color: AppColors.primaryColor,
              child: Container(
                width: double.infinity,
                //height: height * 0.2,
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
                  mainAxisAlignment: MainAxisAlignment.start,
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
                          EdgeInsets.all(15.0),
                        ),
                        maximumSize: WidgetStatePropertyAll<Size>(
                          Size(double.infinity, 46.0),
                        ),
                        minimumSize: WidgetStatePropertyAll<Size>(
                          Size(double.infinity, 46.0),
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(context).pushReplacementNamed(
                          AppPagesNames.LISTBUSINESS,
                          arguments: businessType,
                        );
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
                    OutlinedButton(
                      style: ButtonStyle(
                        minimumSize: WidgetStateProperty.all(
                          const Size(double.infinity, 46.0),
                        ),
                        maximumSize: WidgetStateProperty.all(
                          const Size(double.infinity, 46.0),
                        ),
                        shape: WidgetStateProperty.all(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                        ),
                        side: WidgetStateProperty.all(
                          BorderSide(color: AppColors.primaryColor),
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(context).maybePop();
                      },
                      child: Text(
                        translateLang(context, "back"),
                        style: AppTextStyles.styles14w500,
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

class JobsHeaderWidget extends StatelessWidget {
  final String header;
  final String title;
  final double hPadding;
  final VoidCallback onPressed;
  const JobsHeaderWidget({
    super.key,
    this.hPadding = 20.0,
    required this.header,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: hPadding),
      child: Row(
        children: [
          Text(
            header,
            style: AppTextStyles.styles16w700.copyWith(color: AppColors.black),
          ),
          const Spacer(),
          TextButton.icon(
            iconAlignment: IconAlignment.end,
            onPressed: onPressed,
            icon: Icon(CupertinoIcons.arrow_right, color: AppColors.tipColor),
            label: Text(
              title,
              style: AppTextStyles.styles14w500.copyWith(
                color: AppColors.tipColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class JobsWidget extends StatelessWidget {
  final String image;
  final String jobName;
  final String address;
  final String timing;
  final String rating;
  final VoidCallback onPressed;
  const JobsWidget({
    super.key,
    required this.image,
    required this.jobName,
    required this.address,
    required this.timing,
    required this.rating,
    required this.onPressed,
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
              decoration: BoxDecoration(
                color: AppColors.lightGrey,
                borderRadius: BorderRadius.circular(16.0),
              ),
              child: SvgPicture.asset(image, height: 90.0, width: 90.0),
            ),
            const SizedBox(width: 10.0),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(jobName, style: AppTextStyles.styles18w700),
                const SizedBox(height: 5.0),
                RichText(
                  text: TextSpan(
                    text: "Rabiee",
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
                        text: ".In Califorina",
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
                        color: AppColors.lightGreenColor.withValues(alpha: 0.2),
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
                            "Full Time",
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
                            "Full Time",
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
            const Spacer(),
            SvgPicture.asset(
              AppImages.blackHeart,
              colorFilter: ColorFilter.mode(
                AppColors.lightGrey,
                BlendMode.srcATop,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
