import 'package:svg_flutter/svg_flutter.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_images_path.dart';
import '../../constants/app_pages_names.dart';
import '../../constants/text_styles.dart';
import '../../core/classes/cache_helper.dart';
import '../../core/functions/translate.dart';
import '../../logic/cubit/langugae/language_cubit.dart';
import '../widgets/auth/custom_elevated_btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                flex: 3,
                child: ClipPath(
                  clipper: BottomWaveClipper(),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      // gradient: LinearGradient(
                      //     begin: Alignment.topCenter,
                      //     end: Alignment.bottomCenter,
                      //     colors: [
                      //       AppColors.primaryColor,
                      //       AppColors.white,
                      //     ]),
                    ),
                    child: Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Column(
                          spacing: 10.0,
                          // mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: MediaQuery.sizeOf(context).height * 0.14,
                            ),
                            Center(
                              child: SvgPicture.asset(
                               AppImages.logoSVG,
                                width: 70.0,
                                height: 70.0,
                                color: AppColors.white,
                                fit: BoxFit.cover,
                                placeholderBuilder:
                                    (context) =>
                                        const CircularProgressIndicator(),
                              ),
                              
                              // child: Image.asset(
                              //   AppImages.logo,
                              //   height: 112.0,
                              //   width: 94.0,
                              //   fit: BoxFit.cover,
                              // ),
                            ),
                             SizedBox(
                              height: MediaQuery.sizeOf(context).height * 0.001,
                            ),
                            Text(
                              textAlign: TextAlign.center,
                              translateLang(context, "discover_services"),
                              style: AppTextStyles.styles18w700.copyWith(
                                fontSize: 30.0,
                                color: AppColors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              textAlign: TextAlign.center,
                              translateLang(context, "find_your_destination"),
                              style: AppTextStyles.styles16w500.copyWith(
                                color: AppColors.white,
                              ),
                            ),
                          ],
                        ),
                        Image.asset(AppImages.combined_shape),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20.0),
                  color: AppColors.white,

                  child: Column(
                    spacing: 16.0,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CustomElevatedButton(
                        fun: () async {
                          Navigator.of(
                            context,
                          ).pushReplacementNamed(AppPagesNames.LOGIN);
                        },
                        radius: 50.0,
                        height: 46.0,
                        background: AppColors.primaryColor,
                        text: translateLang(context, "sign_in"),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            translateLang(context, "dont_have_account"),
                            style: AppTextStyles.styles14w500.copyWith(
                              color: AppColors.headerColor,
                            ),
                          ),
                          const SizedBox(width: 5.0),
                          InkWell(
                            onTap: () {
                              Navigator.pushReplacementNamed(
                                context,
                                AppPagesNames.SIGNUP,
                              );
                            },
                            child: Text(
                              translateLang(context, "sign_up"),
                              style: AppTextStyles.styles14w700.copyWith(
                                color: AppColors.primaryColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      // "Continue as Guest" — Apple Guideline 5.1.1(v) compliance
                      GestureDetector(
                        onTap: () {
                          CacheHelper.removeAll();
                          CacheHelper.storeAvatr("");
                          Navigator.of(context).pushNamedAndRemoveUntil(
                            AppPagesNames.HOMEPAGE,
                            (_) => false,
                            arguments: CacheHelper.getRole() ?? false,
                          );
                        },
                        child: Container(
                          width: double.infinity,
                          height: 46.0,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50.0),
                            border: Border.all(
                              color: AppColors.headerColor.withValues(alpha: 0.3),
                              width: 1.0,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              translateLang(context, "continue_as_guest"),
                              style: AppTextStyles.styles14w700.copyWith(
                                color: AppColors.headerColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          Positioned(
            right: 10.0,
            top: 40.0,
            child: BlocBuilder<LanguageCubit, LanguageState>(
              builder: (context, state) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: TextButton(
                    onPressed: () {
                      context.read<LanguageCubit>().changeUserLanguageAPI(
                        CacheHelper.getLang() == "en" ? "ar" : "en",
                      );
                    },
                    child: Text(
                      CacheHelper.getLang() == "en" ? "العربية" : "English",
                      style: AppTextStyles.styles18w700.copyWith(
                        color: AppColors.white,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class BottomWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, size.height - 40); // start from bottom left

    // create wave with quadraticBezierTo
    var firstControlPoint = Offset(size.width / 4, size.height);
    var firstEndPoint = Offset(size.width / 2, size.height - 40);
    path.quadraticBezierTo(
      firstControlPoint.dx,
      firstControlPoint.dy,
      firstEndPoint.dx,
      firstEndPoint.dy,
    );

    var secondControlPoint = Offset(size.width * 3 / 4, size.height - 80);
    var secondEndPoint = Offset(size.width, size.height - 40);
    path.quadraticBezierTo(
      secondControlPoint.dx,
      secondControlPoint.dy,
      secondEndPoint.dx,
      secondEndPoint.dy,
    );

    path.lineTo(size.width, 0); // go to top right
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
