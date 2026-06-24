import 'dart:io';
import 'package:ezzalarab/core/classes/cache_helper.dart';
import 'package:ezzalarab/logic/cubit/langugae/language_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:toastification/toastification.dart';
import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/app_images_path.dart';
import 'package:ezzalarab/constants/app_pages_names.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/core/classes/validations.dart';
import 'package:ezzalarab/core/functions/show_toast.dart';
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:ezzalarab/logic/cubit/auth/login/login_cubit.dart';
import 'package:ezzalarab/presentation/widgets/auth/custom_elevated_btn.dart';

class LogInScreen extends StatefulWidget {
  const LogInScreen({super.key});

  @override
  State<LogInScreen> createState() => _LogInState();
}

class _LogInState extends State<LogInScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    //final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Stack(
        children: [
          Container(
            height: double.infinity,
            width: double.infinity,
            child: Column(
              children: [
                Expanded(
                  flex: 1,
                  child: Center(
                    //color: Colors.amber,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // SizedBox(
                        //   width: MediaQuery.sizeOf(context).width / 2 - 94 / 2,
                        // ),
                        Center(
                          child: SvgPicture.asset(
                            AppImages.logoSVG,
                            width: 70.0,
                            height: 90.0,
                            color: AppColors.white,
                            fit: BoxFit.cover,
                            placeholderBuilder:
                                (context) => const CircularProgressIndicator(),
                          ),
                        ),
                        // Image.asset(
                        //   AppImages.logo,
                        //   width: 94,
                        //   height: 122,
                        //   fit: BoxFit.fill,
                        // ),
                        // const Spacer(),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(20.0),
                        topRight: Radius.circular(20.0),
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Form(
                        key: _formKey,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              height: 4.0,
                              width: 36.0,
                              margin: const EdgeInsets.symmetric(
                                vertical: 20.0,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.lightGrey,
                                borderRadius: BorderRadius.circular(2.0),
                              ),
                            ),
                            Text(
                              translateLang(context, "welcome_back"),
                              style: AppTextStyles.styles16w700,
                            ),
                            const SizedBox(height: 20.0),
                            Text(
                              translateLang(context, "login_title"),
                              style: AppTextStyles.styles14w500,
                            ),
                            const SizedBox(height: 24.0),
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
                            const SizedBox(height: 10.0),
                            AutofillGroup(
                              child: TextFormField(
                                controller: _emailController,
                                textInputAction: TextInputAction.done,
                                //textDirection:  TextDirection.ltr,
                                keyboardType: TextInputType.emailAddress,
                                autofillHints: const [AutofillHints.email],
                                style: AppTextStyles.styles14w500Label,
                                validator:
                                    (value) => Validations.validateEmail(
                                      context,
                                      value,
                                    ),
                                decoration: InputDecoration(
                                  prefixIcon: Icon(
                                    Icons.mail_outline_outlined,
                                    color: AppColors.borderColor,
                                  ),
                                  hintText: 'linda@framcreative.com',
                                  hintStyle: AppTextStyles.styles14w500,
                                  suffix: Icon(
                                    CupertinoIcons.question_circle,
                                    color: AppColors.borderColor,
                                  ),
                                  // suffix: Column(
                                  //   mainAxisAlignment: MainAxisAlignment.center,
                                  //   children: [
                                  //     SvgPicture.asset(
                                  //       AppImages.helpIcon,
                                  //       width: 20.0,
                                  //       height: 20.0,
                                  //       colorFilter: ColorFilter.mode(
                                  //         AppColors.borderColor,
                                  //         BlendMode.srcIn,
                                  //       ),
                                  //     ),
                                  //   ],
                                  // ),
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
                            ),
                            const SizedBox(height: 20.0),
                            //password here
                            PasswordWidget(
                              passwordController: _passwordController,
                            ),
                            const SizedBox(height: 10.0),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () {
                                  Navigator.of(
                                    context,
                                  ).pushNamed(AppPagesNames.FORGETPASSWORD);
                                },
                                child: Text(
                                  translateLang(context, "forget_password"),
                                  style: AppTextStyles.styles16w500.copyWith(
                                    color: AppColors.primaryColor,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 20.0),
                            //Login button widget
                            LoginButton(
                              email: _emailController.text,
                              onTap: () {
                                login(context);
                              },
                            ),
                            const SizedBox(height: 20.0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(child: DottedLineWidget()),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10.0,
                                  ),
                                  child: Text(
                                    translateLang(context, "or_login_with"),
                                    style: AppTextStyles.styles14w500.copyWith(
                                      color: AppColors.headerColor,
                                    ),
                                  ),
                                ),

                                Expanded(child: DottedLineWidget()),
                              ],
                            ),
                            SizedBox(height: height * 0.03),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              spacing: 20.0,
                              children: [
                                // SocialButton(
                                //   icon: AppImages.facebook,
                                //   onTap: () {
                                //     context
                                //         .read<LoginCubit>()
                                //         .loginWithFacebook();
                                //   },
                                // ),
                                SocialButton(
                                  icon: AppImages.google,
                                  onTap: () {
                                    context
                                        .read<LoginCubit>()
                                        .signInWithGoogle();
                                  },
                                ),
                                if (Platform.isIOS)
                                  SocialButton(
                                    icon: AppImages.apple,
                                    onTap: () {
                                      context
                                          .read<LoginCubit>()
                                          .loginWithApple();
                                    },
                                  ),
                              ],
                            ),
                            const SizedBox(height: 30.0),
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
                                    Navigator.pushNamed(
                                      context,
                                      AppPagesNames.SIGNUP,
                                    );
                                  },
                                  child: Text(
                                    translateLang(context, "sign_up"),
                                    style: AppTextStyles.styles14w700.copyWith(
                                      color: AppColors.black,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20.0),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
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
                      CacheHelper.getLang() == "en" ? "العربية" : "ِEnglish",
                      style: AppTextStyles.styles18w700.copyWith(
                        color: AppColors.white,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Positioned(
            left: 10.0,
            top: 40.0,
            child: TextButton(
              onPressed: () {
                CacheHelper.removeAll();
                CacheHelper.storeAvatr("");
                Navigator.of(context).pushNamedAndRemoveUntil(
                  AppPagesNames.HOMEPAGE,
                  (_) => false,
                  arguments: CacheHelper.getRole() ?? false,
                );
              },
              child: Text(
                translateLang(context, "skip"),
                style: AppTextStyles.styles18w700.copyWith(
                  color: AppColors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void login(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      // _formKey.currentState!.save();
      context.read<LoginCubit>().login(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );
    }
  }

  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}

class LoginButton extends StatelessWidget {
  final String email;
  final VoidCallback onTap;
  const LoginButton({Key? key, required this.onTap, required this.email})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) async {
        if (state is LoginSuccessState) {
          if (state.isVerified) {
            showToast(
              context,
              title: "success",
              desc: translateLang(context, "login_success"),
              type: ToastificationType.success,
            );
            Navigator.of(context).pushNamedAndRemoveUntil(
              AppPagesNames.HOMEPAGE,
              (_) => false,
              arguments: CacheHelper.getRole() ?? false,
            );
          } else {
            Navigator.pushNamed(
              context,
              AppPagesNames.VERIFYOTP,
              arguments: {"email": email, "route": AppPagesNames.LOGIN},
            );
            await CacheHelper.storeVerification(false);
          }
        }
        if (state is LoginFailureState) {
          showToast(
            context,
            title: "error",
            desc: state.message,
            type: ToastificationType.error,
          );
        }
      },
      builder: (context, state) {
        if (state is LoginLoadingState) {
          return Center(
            child: CircularProgressIndicator(
              color: AppColors.primaryColor,
              valueColor: AlwaysStoppedAnimation(AppColors.primaryColor),
            ),
          );
        }
        return CustomElevatedButton(
          fun: onTap,
          radius: 50.0,
          background: AppColors.primaryColor,
          text: translateLang(context, "login"),
        );
      },
    );
  }
}

class PasswordWidget extends StatelessWidget {
  final TextEditingController passwordController;
  const PasswordWidget({super.key, required this.passwordController});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      // ignore: unnecessary_type_check
      buildWhen: (previous, current) => current is LoginState,
      builder: (context, state) {
        // final cubit = context.read<LoginCubit>();
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  textAlign: TextAlign.left,
                  translateLang(context, "password"),
                  style: AppTextStyles.styles14w700,
                ),
                const Spacer(),
                InkWell(
                  onTap: () {
                    context.read<LoginCubit>().togglePasswordState();
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        AppImages.eyeIcon,
                        width: 24.0,
                        height: 24.0,
                        colorFilter: ColorFilter.mode(
                          AppColors.black,
                          BlendMode.srcIn,
                        ),
                      ),
                      // Icon(
                      //   !state.isPasswordShown
                      //       ? Icons.visibility_outlined
                      //       : Icons.visibility_off,
                      //   color: Colors.black,
                      // ),
                      const SizedBox(width: 5.0),
                      Text(
                        !state.isPasswordShown
                            ? translateLang(context, "show")
                            : translateLang(context, "hide"),
                        style: TextStyle(
                          fontSize: 14.0,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff344054),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10.0),

            AutofillGroup(
              child: TextFormField(
                controller: passwordController,
                obscureText: !state.isPasswordShown,
                textInputAction: TextInputAction.done,
                keyboardType: TextInputType.visiblePassword,
                autofillHints: const [AutofillHints.password],
                style: AppTextStyles.styles14w500Label,
                validator:
                    (value) => Validations.validatePassword(context, value),
                decoration: InputDecoration(
                  hintText: translateLang(context, "your_password"),
                  hintStyle: AppTextStyles.styles14w500,
                  prefixIcon: Icon(
                    Icons.lock_open_outlined,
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
            ),
          ],
        );
      },
    );
  }
}

class DottedLineWidget extends StatelessWidget {
  final double width;
  final Color color;

  const DottedLineWidget({
    Key? key,
    this.width = 200,
    this.color = const Color(0xFFD2D6DB),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 1.0,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: color,
            width: 1.0,
            style: BorderStyle.solid,
          ),
        ),
      ),
    );
  }
}

class SocialButton extends StatelessWidget {
  final String icon;
  final VoidCallback? onTap;
  const SocialButton({super.key, required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(7.0),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade200, width: 1.0),
          borderRadius: BorderRadius.circular(50.0),
        ),
        child: SvgPicture.asset(icon, width: 30.0, height: 30.0),
      ),
    );
  }
}
