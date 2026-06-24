import 'dart:developer';

import 'package:svg_flutter/svg.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_images_path.dart';
import '../../../constants/app_pages_names.dart';
import '../../../constants/text_styles.dart';
import '../../../core/classes/cache_helper.dart';
import '../../../core/classes/validations.dart';
import '../../../core/functions/show_toast.dart';
import '../../../core/functions/translate.dart';
import '../../../logic/cubit/auth/forget_password/forget_password_cubit.dart';
import '../../widgets/custom_elevated_btn.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();

  final GlobalKey<FormState> forgetPasswordKey = GlobalKey<FormState>();

  void forgotPassword() {
    var isValid = forgetPasswordKey.currentState!.validate();
    if (!isValid) {
      return;
    }
    //forgetPasswordKey.currentState!.save();
    context.read<ForgetPasswordCubit>().sendOtp(
      email: _emailController.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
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
              Container(
                color: AppColors.primaryColor,
                child: Container(
                  height: height * 0.4,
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
                        key: forgetPasswordKey,
                        child: Column(
                          children: [
                            SizedBox(height: height * 0.02),
                            Text(
                              translateLang(
                                context,
                                "forget_password",
                              ).replaceFirst(
                                CacheHelper.getLang() == "en" ? "?" : "؟",
                                "",
                              ),
                              style: AppTextStyles.styles16w600,
                            ),
                            SizedBox(height: height * 0.010),
                            Text(
                              textAlign: TextAlign.center,
                              translateLang(context, "verification_sent_email"),
                              style: AppTextStyles.styles14w500,
                            ),
                            SizedBox(height: height * 0.030),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  textAlign: TextAlign.left,
                                  translateLang(context, "email"),
                                  style: AppTextStyles.styles14w700,
                                ),
                              ],
                            ),
                            const SizedBox(height: 5.0),
                            TextFormField(
                              controller: _emailController,
                              textInputAction: TextInputAction.done,
                              //textDirection:  TextDirection.ltr,
                              keyboardType: TextInputType.emailAddress,
                              autofillHints: const [AutofillHints.email],
                              style: AppTextStyles.styles14w500Label,
                              validator:
                                  (value) =>
                                      Validations.validateEmail(context, value),
                              decoration: InputDecoration(
                                hintText: 'linda@framcreative.com',
                                hintStyle: AppTextStyles.styles14w500,
                                suffix: Icon(
                                  CupertinoIcons.question_circle,
                                  color: AppColors.borderColor,
                                ),

                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 14.0,
                                  vertical: 10.0,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(50.0),
                                  borderSide: BorderSide(
                                    color: AppColors.borderColor,
                                    width: 1.0,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(50.0),
                                  borderSide: BorderSide(
                                    color: AppColors.borderColor,
                                    width: 1.0,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: height * 0.030),
                            BlocConsumer<
                              ForgetPasswordCubit,
                              ForgetPasswordState
                            >(
                              listener: (context, state) {
                                if (state is ForgetPasswordSucessState) {
                                  showToast(
                                    context,
                                    title: "",
                                    desc: state.messsage,
                                    type: ToastificationType.success,
                                  );
                                  log("email: ${_emailController.text.trim()}");
                                  Navigator.pushReplacementNamed(
                                    context,
                                    AppPagesNames.VERIFYOTP,
                                    arguments: {
                                      "email": _emailController.text.trim(),
                                      "route": AppPagesNames.FORGETPASSWORD,
                                    },
                                  );
                                } else if (state
                                    is ForgetPasswordFailureState) {
                                  showToast(
                                    context,
                                    title: "",
                                    desc: state.error,
                                    type: ToastificationType.error,
                                  );
                                }
                              },
                              builder: (context, state) {
                                if (state is ForgetPasswordLoadingState) {
                                  return Center(
                                    child: CircularProgressIndicator(
                                      color: AppColors.primaryColor,
                                    ),
                                  );
                                }

                                return CustomElevatedButton(
                                  fun: () {
                                    forgotPassword();
                                  },
                                  radius: 50.0,
                                  background: AppColors.primaryColor,
                                  text: translateLang(
                                    context,
                                    "send_verifi_code",
                                  ),
                                );
                              },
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
