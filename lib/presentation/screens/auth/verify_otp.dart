import 'dart:developer';
import 'package:ezzalarab/core/classes/cache_helper.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:flutter_svg/svg.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_images_path.dart';
import '../../../constants/app_pages_names.dart';
import '../../../constants/text_styles.dart';
import '../../../core/functions/black_loading.dart';
import '../../../core/functions/show_toast.dart';
import '../../../core/functions/translate.dart';
import '../../../logic/cubit/auth/forget_password/forget_password_cubit.dart';
import '../../../logic/cubit/auth/verify_otp/verify_otp_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key});

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final TextEditingController _verifyCodeTextEditingController =
      TextEditingController();
  final GlobalKey<FormState> verifyOtpKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final args = ModalRoute.of(context)!.settings.arguments;
      log("Arguments: ${ModalRoute.of(context)?.settings.arguments}");
      if (args != null && args is Map<String, dynamic>) {
        email = args["email"];
        previousRoute = args["route"];
        log("previousRoute=====>>> $previousRoute");
      }
    });
  }

  String previousRoute = '';
  String email = '';
  void verifyOtpCode() {
    var isValid = verifyOtpKey.currentState!.validate();
    if (!isValid) {
      return;
    }
    verifyOtpKey.currentState!.save();
    context.read<VerifyOtpCubit>().verifyOtp(
      email: email,
      code: _verifyCodeTextEditingController.text.trim(),
    );
  }

  void resendOtpCode(String email) {
    context.read<VerifyOtpCubit>().resendOtp(email);
    context.read<VerifyOtpCubit>().startTimer();
    context.read<ForgetPasswordCubit>().sendOtp(email: email);
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    // final args = ModalRoute.of(context)!.settings.arguments;
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                flex: 2,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    // gradient: LinearGradient(
                    //   begin: Alignment.topCenter,
                    //   end: Alignment.bottomCenter,
                    //   colors: [AppColors.primaryColor, AppColors.white],
                    // ),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      AppImages.logoSVG,
                      width: 130.0,
                      height: 130.0,
                      color: AppColors.white,
                      fit: BoxFit.cover,
                      placeholderBuilder:
                          (context) => const CircularProgressIndicator(),
                    ),
                  ),
                ),
              ),
              ColoredBox(
                color: AppColors.primaryColor,
                child: Container(
                  height: height * 0.36,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: AppColors.borderColor,
                        offset: Offset(0, 1),
                        blurRadius: 5.0,
                        spreadRadius: 5.0,
                      ),
                    ],
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(16.0),
                      topLeft: Radius.circular(16),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: SingleChildScrollView(
                      child: Form(
                        key: verifyOtpKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(height: height * 0.02),
                            Text(
                              translateLang(context, "verify_account_here"),
                              style: AppTextStyles.styles16w600,
                            ),
                            SizedBox(height: height * 0.010),
                            Text(
                              textAlign: TextAlign.center,
                              translateLang(context, "use_code_to_v_account"),
                              style: AppTextStyles.styles14w500,
                            ),
                            SizedBox(height: height * 0.020),
                            BlocConsumer<VerifyOtpCubit, VerifyOtpState>(
                              listener: (context, state) async {
                                if (state is VerifyOtpSuccess) {
                                  Navigator.of(context).pop();
                                  showToast(
                                    context,
                                    title: "",
                                    desc: state.message,
                                    type: ToastificationType.success,
                                  );
                                  if (previousRoute == AppPagesNames.SIGNUP ||
                                      previousRoute == AppPagesNames.LOGIN) {
                                    Navigator.pushReplacementNamed(
                                      context,
                                      AppPagesNames.HOMEPAGE,
                                      arguments: CacheHelper.getRole() ?? false,
                                    );
                                    await CacheHelper.storeVerification(true);
                                  } else {
                                    Navigator.pushReplacementNamed(
                                      context,
                                      AppPagesNames.RESETPASSWORD,
                                      arguments: email,
                                    );
                                  }
                                } else if (state is VerifyOtpFailure) {
                                  Navigator.of(context).pop();
                                  showToast(
                                    context,
                                    title: "",
                                    desc: state.errorMessage,
                                    type: ToastificationType.error,
                                  );
                                } else if (state is VerifyOtpLoading) {
                                  showLoadingDialogue(context);
                                }
                              },
                              builder: (context, state) {
                                return OtpTextField(
                                  numberOfFields: 6,
                                  obscureText: false,
                                  borderColor: AppColors.primaryColor,
                                  focusedBorderColor: AppColors.borderColor,
                                  showFieldAsBox: true,
                                  borderRadius: BorderRadius.circular(60.0),
                                  onSubmit: (String verificationCode) {
                                    _verifyCodeTextEditingController.text =
                                        verificationCode;
                                    verifyOtpCode();
                                  },
                                );
                              },
                            ),
                            SizedBox(height: height * 0.005),
                            Padding(
                              padding: const EdgeInsets.only(left: 20.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    translateLang(
                                      context,
                                      "not_receive_code_yet",
                                    ),
                                    //S.of(context).not_receive_code,
                                    style: AppTextStyles.styles12w500.copyWith(
                                      color: AppColors.black,
                                    ),
                                  ),
                                  //const SizedBox(width: 1.0),
                                  BlocBuilder<VerifyOtpCubit, VerifyOtpState>(
                                    builder: (context, state) {
                                      if (state is VerifyOtpTimerUpdate &&
                                          !state.isResendEnabled) {
                                        return Text(
                                          '(${state.secondsRemaining})',
                                          style: AppTextStyles.styles12w500
                                              .copyWith(
                                                color: AppColors.primaryColor,
                                              ),
                                        );
                                      } else {
                                        return TextButton(
                                          onPressed: () => resendOtpCode(email),
                                          child: Text(
                                            translateLang(context, "resend"),
                                            style: AppTextStyles.styles14w500
                                                .copyWith(
                                                  color: AppColors.primaryColor,
                                                ),
                                          ),
                                        );
                                      }
                                    },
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
              ),
            ],
          ),

          // 🔙 Back Button (positioned above logo)
          Positioned(
            top: MediaQuery.of(context).padding.top + 8,
            left: 8,
            child: IconButton(
              icon: Icon(Icons.arrow_back_ios_new, color: AppColors.white),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
    );
  }
}
