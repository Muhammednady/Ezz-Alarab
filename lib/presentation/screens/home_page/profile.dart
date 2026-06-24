import 'package:ezzalarab/core/classes/guest_mode_helper.dart';
import 'package:ezzalarab/presentation/widgets/auth/custom_elevated_btn.dart';
import 'package:ezzalarab/presentation/widgets/custom_appbar.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_images_path.dart';
import '../../../constants/app_pages_names.dart';
import '../../../constants/text_styles.dart';
import '../../../core/classes/cache_helper.dart';
import '../../../core/functions/black_loading.dart';
import '../../../core/functions/show_toast.dart';
import '../../../core/functions/translate.dart';
import '../../../logic/cubit/home_pages/profile/profile_cubit.dart';
import '../../widgets/dotted_line_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:svg_flutter/svg_flutter.dart';
import 'package:toastification/toastification.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String? isGuest;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final token = await CacheHelper.getAuthToken();

      if (mounted) {
        setState(() {
          isGuest = token;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    //final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: FixedLeadingAppBar(
        title: translateLang(context, "profile"),
        leading: SizedBox.shrink(),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 15.0),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Container(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: width * 0.09,
                    backgroundColor: AppColors.white,
                    child: CircleAvatar(
                      radius: width * 0.08,
                      backgroundImage:
                        (CacheHelper.getAvatar()?.isEmpty ?? true)
                            ? AssetImage(AppImages.profileImage) as ImageProvider
                            : NetworkImage(CacheHelper.getAvatar()!),
                    ),
                  ),

                  Text(
                    CacheHelper.getName() ?? '-------',
                    style: AppTextStyles.styles18w700.copyWith(
                      fontFamily: AppTextStyles.ibmArabic,
                    ),
                  ),

                  const SizedBox(height: 5.0),
                  Text(
                    CacheHelper.getEmail() ?? '-----------',
                    style: AppTextStyles.styles16w400.copyWith(
                      color: AppColors.subHeader,
                    ),
                  ),
                ],
              ),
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
                      ProfileWidget(
                        image: AppImages.pencil,
                        field: translateLang(context, "personal_information"),
                        onPressed: () {
                          if (GuestModeHelper.isGuest()) {
                            GuestModeHelper.showLoginRequiredDialog(context);
                            return;
                          }
                          Navigator.of(
                            context,
                          ).pushNamed(AppPagesNames.EDIT_PROFILE);
                        },
                      ),
                      DottedLineWidget(width: double.infinity),
                      ProfileWidget(
                        image: AppImages.applied_jobs,
                        field: translateLang(context, "applied_jobs"),
                        onPressed: () {
                          if (GuestModeHelper.isGuest()) {
                            GuestModeHelper.showLoginRequiredDialog(context);
                            return;
                          }
                          Navigator.of(
                            context,
                          ).pushNamed(AppPagesNames.applied_jobs);
                        },
                      ),
                      DottedLineWidget(width: double.infinity),
                      ProfileWidget(
                        image: AppImages.settings,
                        field: translateLang(context, "settings"),
                        onPressed: () {
                          if (GuestModeHelper.isGuest()) {
                            GuestModeHelper.showLoginRequiredDialog(context);
                            return;
                          }
                          Navigator.of(
                            context,
                          ).pushNamed(AppPagesNames.SETTINGS);
                        },
                      ),
                      DottedLineWidget(width: double.infinity),
                      ProfileWidget(
                        image: AppImages.globe,
                        field: translateLang(context, "language"),
                        onPressed: () {
                          Navigator.of(
                            context,
                          ).pushNamed(AppPagesNames.LANGUAGE);
                        },
                      ),
                      DottedLineWidget(width: double.infinity),
                      ProfileWidget(
                        image: AppImages.question_mark_circle,
                        field: translateLang(context, "help_feedback"),
                        onPressed: () {
                          if (GuestModeHelper.isGuest()) {
                            GuestModeHelper.showLoginRequiredDialog(context);
                            return;
                          }
                          Navigator.of(
                            context,
                          ).pushNamed(AppPagesNames.HELP_FEEDBACK);
                        },
                      ),
                      isGuest == null
                          ? CustomElevatedButton(
                            fun: () async {
                              if (await CacheHelper.getAuthToken() == null) {
                                Navigator.of(context).pushNamedAndRemoveUntil(
                                  AppPagesNames.LOGIN,
                                  (_) => false,
                                );
                                return;
                              }
                            },
                            background: AppColors.primaryColor,
                            text: translateLang(context, "create_account"),
                          )
                          : BlocConsumer<ProfileCubit, ProfileState>(
                            listener: (context, state) {
                              if (state is ProfileLoadingLoggedOut) {
                                showLoadingDialogue(
                                  context,
                                  text: translateLang(
                                    context,
                                    "logging_out....",
                                  ),
                                );
                              }
                              if (state is ProfileSuccessLoggedOut) {
                                Navigator.of(
                                  context,
                                ).pop(); // Close the loading dialog
                                showToast(
                                  context,
                                  title: "success",
                                  desc: translateLang(
                                    context,
                                    "logout_success",
                                  ),
                                  type: ToastificationType.success,
                                );
                                Navigator.of(context).pushNamedAndRemoveUntil(
                                  AppPagesNames.LOGIN,
                                  (_) => false,
                                );
                              }

                              if (state is ProfileFailureLoggedOut) {
                                Navigator.of(
                                  context,
                                ).pop(); // Close the loading dialog
                                showToast(
                                  context,
                                  title: "error",
                                  desc: translateLang(context, "logout_failed"),
                                  type: ToastificationType.error,
                                );
                              }
                            },
                            builder: (context, state) {
                              return ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  elevation: 0.0,
                                  maximumSize: Size(double.infinity, 60.0),
                                  minimumSize: Size(double.infinity, 60.0),
                                  backgroundColor: Color(0xFFFEF3F2),
                                  side: BorderSide(
                                    width: 1.0,
                                    color: Color(0xFFFECDCA),
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30.0),
                                  ),
                                ),
                                onPressed: () async {
                                  context.read<ProfileCubit>().logout();
                                }, //1-7147142687

                                label: Text(
                                  translateLang(context, "exit"),
                                  style: AppTextStyles.styles16w700.copyWith(
                                    color: AppColors.amberColor,
                                  ),
                                ),
                                icon: SvgPicture.asset("assets/svg/logout.svg"),
                              );
                            },
                          ),
                      const SizedBox(height: 10.0),
                      Row(
                        children: [
                          Text(
                            translateLang(context, "Organized_by"),
                            style: AppTextStyles.styles18w700.copyWith(
                              color: AppColors.primaryColor,
                            ),
                          ),
                          const Spacer(),
                          InkWell(
                            onTap: () async {
                              final Uri url = Uri.parse(
                                'https://mindset-training.tech/',
                              );
                              if (await canLaunchUrl(url)) {
                                await launchUrl(
                                  url,
                                  mode: LaunchMode.externalApplication,
                                );
                              }
                            },
                            borderRadius: BorderRadius.circular(
                              MediaQuery.of(context).size.width * 0.05,
                            ),
                            child: CircleAvatar(
                              radius: MediaQuery.of(context).size.width * 0.05,
                              backgroundImage:
                                  Image.asset(AppImages.mindlogo).image,
                            ),
                          ),
                          // const SizedBox(width: 5.0),
                          // CircleAvatar(
                          //   radius: MediaQuery.of(context).size.width * 0.05,
                          //   backgroundImage:
                          //       Image.asset(AppImages.softcraftlogo).image,
                          // ),
                        ],
                      ),
                      const SizedBox(height: 15.0),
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

class ProfileWidget extends StatelessWidget {
  final String image;
  final String field;
  final VoidCallback onPressed;
  const ProfileWidget({
    super.key,
    required this.image,
    required this.field,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 30.0),
        child: Row(
          children: [
            SvgPicture.asset(image, height: 25.0, width: 25.0),
            // SvgPicture.asset(image, height: 90.0, width: 90.0),
            const SizedBox(width: 10.0),
            Text(field, style: AppTextStyles.styles16w700),
            const Spacer(),
            CacheHelper.getLang() == 'en'
                ? SvgPicture.asset(AppImages.rightArrow)
                : Icon(
                  Icons.keyboard_arrow_left_outlined,
                  color: AppColors.black,
                ),
          ],
        ),
      ),
    );
  }
}
