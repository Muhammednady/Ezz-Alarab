import 'dart:io';

import 'package:url_launcher/url_launcher.dart';

import 'package:ezzalarab/core/classes/location_guard.dart';
import 'package:ezzalarab/core/functions/black_loading.dart';
import 'package:ezzalarab/logic/cubit/auth/login/login_cubit.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_images_path.dart';
import '../../../constants/app_pages_names.dart';
import '../../../constants/text_styles.dart';
import '../../../core/classes/cache_helper.dart';
import '../../../core/classes/validations.dart';
import '../../../core/functions/show_toast.dart';
import '../../../core/functions/translate.dart';
import '../../../logic/cubit/auth/register/register_cubit.dart';
import '../../../logic/cubit/langugae/language_cubit.dart';
import '../../widgets/auth/custom_elevated_btn.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:toastification/toastification.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignupState();
}

class _SignupState extends State<SignUpScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      bool allowed = await LocationGuard.ensureLocation(context);
      if (!allowed) return;
    });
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
                SizedBox(
                  height: height * 0.2,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: height * 0.04),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              AppImages.logoSVG,
                              width: 80.0,
                              height: 56.0,
                              color: AppColors.white,
                              fit: BoxFit.cover,
                              placeholderBuilder:
                                  (context) =>
                                      const CircularProgressIndicator(),
                            ),
                          ],
                        ),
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
                        topRight: Radius.circular(30.0),
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Form(
                        key: _formKey,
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
                              translateLang(context, "register"),
                              style: AppTextStyles.styles16w700,
                            ),
                            const SizedBox(height: 20.0),
                            Text(
                              translateLang(context, "register_title"),
                              style: AppTextStyles.styles14w500,
                            ),
                            SizedBox(height: 24.0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  textAlign: TextAlign.left,
                                  translateLang(context, "name"),
                                  style: AppTextStyles.styles14w700,
                                ),
                              ],
                            ),
                            const SizedBox(height: 10.0),
                            TextFormField(
                              controller: _nameController,
                              textInputAction: TextInputAction.done,
                              keyboardType: TextInputType.name,
                              autofillHints: const [AutofillHints.name],
                              style: AppTextStyles.styles14w500Label,
                              validator:
                                  (value) => Validations.validateText(
                                    value: value,
                                    text: translateLang(
                                      context,
                                      "name_required",
                                    ),
                                  ),
                              decoration: InputDecoration(
                                hintText: translateLang(context, "your_name"),
                                hintStyle: AppTextStyles.styles14w500.copyWith(
                                  color: AppColors.headerColor,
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
                            const SizedBox(height: 20.0),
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
                            TextFormField(
                              controller: _emailController,
                              textInputAction: TextInputAction.done,
                              keyboardType: TextInputType.emailAddress,
                              autofillHints: const [AutofillHints.email],
                              style: AppTextStyles.styles14w500Label,
                              validator:
                                  (value) =>
                                      Validations.validateEmail(context, value),
                              decoration: InputDecoration(
                                hintText: 'linda@framcreative.com',
                                hintStyle: AppTextStyles.styles14w500.copyWith(
                                  color: AppColors.headerColor,
                                ),
                                suffix: Icon(
                                  CupertinoIcons.question_circle,
                                  color: AppColors.headerColor,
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
                            const SizedBox(height: 20.0),
                            PasswordsAndTermsWidget(
                              passwordController: _passwordController,
                              confirmPasswordController:
                                  _confirmPasswordController,
                            ),
                            const SizedBox(height: 10.0),

                            BlocConsumer<RegisterCubit, RegisterState>(
                              // buildWhen:
                              //     (previous, current) =>
                              //         current is RegisterLoadingState ||
                              //         current is RegisterFailureState ||
                              //         current is RegisterSuccessState,
                              listener: (context, state) async {
                                if (state is RegisterFailureState) {
                                  showToast(
                                    context,
                                    title: "error",
                                    desc: state.message,
                                    type: ToastificationType.error,
                                  );
                                }
                                if (state is RegisterSuccessState) {
                                  showToast(
                                    context,
                                    title: "success",
                                    desc: translateLang(
                                      context,
                                      "register_success",
                                    ),
                                    type: ToastificationType.success,
                                  );
                                  Navigator.pushNamed(
                                    context,
                                    AppPagesNames.VERIFYOTP,
                                    arguments: {
                                      "email": _emailController.text.trim(),
                                      "route": AppPagesNames.SIGNUP,
                                    },
                                  );
                                  await CacheHelper.storeVerification(false);
                                }
                              },
                              builder: (context, state) {
                                if (state is RegisterLoadingState) {
                                  return Center(
                                    child: CircularProgressIndicator(
                                      color: AppColors.primaryColor,
                                    ),
                                  );
                                }
                                return CustomElevatedButton(
                                  fun: () {
                                    if (state.isChecked) {
                                      register(context);
                                    } else {
                                      showToast(
                                        context,
                                        title: "warning",
                                        desc: "check_terms_policy_first",
                                        type: ToastificationType.warning,
                                      );
                                    }
                                  },
                                  radius: 50.0,
                                  background: AppColors.primaryColor,
                                  text: translateLang(context, "sign_up"),
                                );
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
                                    translateLang(context, "or_register_with"),
                                    style: AppTextStyles.styles14w500.copyWith(
                                      color: AppColors.headerColor,
                                    ),
                                  ),
                                ),

                                Expanded(child: DottedLineWidget()),
                              ],
                            ),
                            SizedBox(height: height * 0.03),

                            BlocConsumer<LoginCubit, LoginState>(
                              listener: (context, state) {
                                if (state is LoginLoadingState) {
                                  showLoadingDialogue(context);
                                }
                                if (state is LoginSuccessState) {
                                  Navigator.pop(context);
                                  if (state.isVerified) {
                                    showToast(
                                      context,
                                      title: "success",
                                      desc: translateLang(
                                        context,
                                        "login_success",
                                      ),
                                      type: ToastificationType.success,
                                    );
                                    Navigator.of(
                                      context,
                                    ).pushNamedAndRemoveUntil(
                                      AppPagesNames.HOMEPAGE,
                                      (_) => false,
                                      arguments: CacheHelper.getRole() ?? false,
                                    );
                                  } else {
                                    Navigator.pushNamed(
                                      context,
                                      AppPagesNames.VERIFYOTP,
                                      arguments: {
                                        "email": _emailController.text,
                                        "route": AppPagesNames.LOGIN,
                                      },
                                    );
                                  }
                                }
                                if (state is LoginFailureState) {
                                  Navigator.pop(context);
                                  showToast(
                                    context,
                                    title: "error",
                                    desc: state.message,
                                    type: ToastificationType.error,
                                  );
                                }
                              },
                              builder: (context, state) {
                                return Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  spacing: 30.0,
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
                                );
                              },
                            ),
                            const SizedBox(height: 30.0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  translateLang(
                                    context,
                                    "already_have_account",
                                  ),
                                  style: AppTextStyles.styles14w500.copyWith(
                                    color: AppColors.headerColor,
                                  ),
                                ),
                                const SizedBox(width: 5.0),
                                InkWell(
                                  onTap: () {
                                    Navigator.pushNamed(
                                      context,
                                      AppPagesNames.LOGIN,
                                    );
                                  },
                                  child: Text(
                                    translateLang(context, "sign_in"),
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
            top: 30.0,
            child: BlocBuilder<LanguageCubit, LanguageState>(
              builder: (context, state) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: TextButton(
                    onPressed: () {
                      context.read<LanguageCubit>().changeLanguage(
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
                  arguments: CacheHelper.getRole(),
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

  void register(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      context.read<RegisterCubit>().register(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
        confirmPassword: _confirmPasswordController.text.trim(),
      );
    }
  }
}

class PasswordsAndTermsWidget extends StatelessWidget {
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  const PasswordsAndTermsWidget({
    super.key,
    required this.passwordController,
    required this.confirmPasswordController,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RegisterCubit, RegisterState>(
      builder: (context, state) {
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
                ShowPasswordWidget(
                  isPasswordShown: state.isPasswordShown,
                  onTap: () {
                    context.read<RegisterCubit>().togglePasswordState();
                  },
                ),
              ],
            ),
            const SizedBox(height: 10.0),

            TextFormField(
              controller: passwordController,
              textInputAction: TextInputAction.done,
              keyboardType: TextInputType.visiblePassword,
              obscureText: !state.isPasswordShown,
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
            const SizedBox(height: 20.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  textAlign: TextAlign.left,
                  translateLang(context, "confirm_password"),
                  style: AppTextStyles.styles14w700,
                ),
                const Spacer(),
                ShowPasswordWidget(
                  isPasswordShown: state.isConfirmPasswordShown,
                  onTap: () {
                    context.read<RegisterCubit>().togglePasswordConfirmState();
                  },
                ),
              ],
            ),
            const SizedBox(height: 10.0),

            TextFormField(
              controller: confirmPasswordController,
              textInputAction: TextInputAction.done,
              obscureText: !state.isConfirmPasswordShown,
              keyboardType: TextInputType.visiblePassword,
              autofillHints: const [AutofillHints.password],
              style: AppTextStyles.styles14w500Label,
              validator:
                  (value) => Validations.validateConfirmPassword(
                    context,
                    value,
                    passwordController.text,
                  ),
              decoration: InputDecoration(
                hintText: translateLang(context, "confirm_password"),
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
            const SizedBox(height: 15.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(width: 5.0),
                InkWell(
                  onTap: () {
                    context.read<RegisterCubit>().changeCheckBoxState();
                  },
                  child: SvgPicture.asset(
                    height: 20.0,
                    width: 20.0,
                    state.isChecked ? AppImages.checked : AppImages.unchecked,
                  ),
                ),
                // Checkbox(value: state.isChecked, onChanged: (value) {}),
                const SizedBox(width: 5.0),
                Expanded(
                  child: GestureDetector(
                    onTap: () async {
                      final uri = Uri.parse(
                        'https://ezzalarabs.com/privacy-policy',
                      );
                      if (await canLaunchUrl(uri)) {
                        await launchUrl(
                          uri,
                          mode: LaunchMode.inAppWebView,
                        );
                      }
                    },
                    child: Text(
                      translateLang(context, "agree_terms"),
                      style: AppTextStyles.styles14w500.copyWith(
                        color: AppColors.primaryColor,
                        decoration: TextDecoration.underline,
                        decorationColor: AppColors.primaryColor,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class ShowPasswordWidget extends StatelessWidget {
  final bool isPasswordShown;
  final VoidCallback onTap;
  const ShowPasswordWidget({
    super.key,
    required this.isPasswordShown,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            AppImages.eyeIcon,
            width: 24.0,
            height: 24.0,
            colorFilter: ColorFilter.mode(AppColors.black, BlendMode.srcIn),
          ),
          // Icon(
          //   !state.isPasswordShown
          //       ? Icons.visibility_outlined
          //       : Icons.visibility_off,
          //   color: Colors.black,
          // ),
          const SizedBox(width: 5.0),
          Text(
            !isPasswordShown
                ? translateLang(context, "show")
                : translateLang(context, "hide"),
            style: TextStyle(
              fontSize: 12.0,
              fontWeight: FontWeight.w500,
              color: Color(0xff344054),
            ),
          ),
        ],
      ),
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
          border: Border.all(color: AppColors.borderColor, width: 1.0),
          borderRadius: BorderRadius.circular(50.0),
        ),
        child: SvgPicture.asset(icon, width: 30.0, height: 30.0),
      ),
    );
  }
}
