
import '../../../constants/app_colors.dart';
import '../../../constants/app_images_path.dart';
import '../../../constants/app_pages_names.dart';
import '../../../constants/text_styles.dart';
import '../../../core/classes/validations.dart';
import '../../../core/functions/show_toast.dart';
import '../../../core/functions/translate.dart';
import '../../../logic/cubit/auth/reset_password/reset_password_cubit.dart';
import '../../widgets/auth/custom_elevated_btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:toastification/toastification.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController _passwordTextEditingController =
      TextEditingController();

  final TextEditingController _confirmPasswordTextEditingController =
      TextEditingController();

  final GlobalKey<FormState> resetPasswordFormKey = GlobalKey<FormState>();
  
  @override
  void initState() {
    super.initState();
    
    
  }
  void resetPassword() {
    var isValid = resetPasswordFormKey.currentState!.validate();
    if (!isValid) {
      return;
    }
    context.read<ResetPasswordCubit>().resetPassword(
      newPassword: _passwordTextEditingController.text.trim(),
      newConfirmPassword: _confirmPasswordTextEditingController.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SingleChildScrollView(
        child: Form(
          key: resetPasswordFormKey,
          child: SizedBox(
            height: height,
            child: Stack(
              children: [
                Column(
                  children: [
                    Expanded(
                      flex: 1,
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
                        child: Center(
                          child: Image.asset(
                            AppImages.logo,
                            height: 150.0,
                            width: 150.0,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: ColoredBox(
                        color: AppColors.primaryColor,
                        child: Container(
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
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                SizedBox(height: height * 0.02),
                                Text(
                                  textAlign: TextAlign.center,
                                  translateLang(context, "create_new_password"),
                                  style: AppTextStyles.styles16w700,
                                ),
                                SizedBox(height: height * 0.02),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20.0,
                                  ),
                                  child: Text(
                                    textAlign: TextAlign.center,
                                    translateLang(
                                      context,
                                      "create_new_password_desc",
                                    ),
                                    style: AppTextStyles.styles12w500,
                                  ),
                                ),
                                SizedBox(height: height * 0.02),
                                PasswordsManagement(
                                  passwordController:
                                      _passwordTextEditingController,
                                  confirmPasswordController:
                                      _confirmPasswordTextEditingController,
                                ),
                                SizedBox(height: height * 0.030),
                                BlocConsumer<
                                  ResetPasswordCubit,
                                  ResetPasswordState
                                >(
                                  listener: (context, state) {
                                    if (state is ResetPasswordSuccessState) {
                                      showToast(
                                        context,
                                        title: "",
                                        desc: state.message,
                                        type: ToastificationType.success,
                                      );
                                      Navigator.pushReplacementNamed(
                                        context,
                                        AppPagesNames.LOGIN,
                                      );
                                    } else if (state
                                        is ResetPasswordFailureState) {
                                      showToast(
                                        context,
                                        title: "",
                                        desc: state.error,
                                        type: ToastificationType.error,
                                      );
                                    }
                                  },
                                  builder: (context, state) {
                                    if (state is ResetPasswordLoadingState) {
                                      return Center(
                                        child: CircularProgressIndicator(
                                          color: AppColors.primaryColor,
                                        ),
                                      );
                                    }

                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 15.0,
                                      ),
                                      child: CustomElevatedButton(
                                        radius: 20.0,
                                        fun: () {
                                          resetPassword();
                                        },
                                        background: AppColors.primaryColor,
                                        text: translateLang(
                                          context,
                                          "continue",
                                        ),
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
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class PasswordsManagement extends StatelessWidget {
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  const PasswordsManagement({
    super.key,
    required this.passwordController,
    required this.confirmPasswordController,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ResetPasswordCubit, ResetPasswordState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    textAlign: TextAlign.left,
                    translateLang(context, "new_password"),
                    style: AppTextStyles.styles14w700,
                  ),
                  const Spacer(),
                  ShowPasswordWidget(
                    isPasswordShown: state.isNewPasswordShown,
                    onTap: () {
                      context
                          .read<ResetPasswordCubit>()
                          .toggleNewPasswordState();
                    },
                  ),
                ],
              ),
              const SizedBox(height: 10.0),

              TextFormField(
                controller: passwordController,
                textInputAction: TextInputAction.done,
                keyboardType: TextInputType.visiblePassword,
                obscureText: !state.isNewPasswordShown,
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
                    translateLang(context, "confirm_new_password"),
                    style: AppTextStyles.styles14w700,
                  ),
                  const Spacer(),
                  ShowPasswordWidget(
                    isPasswordShown: state.isConfirmNewPasswordShown,
                    onTap: () {
                      context
                          .read<ResetPasswordCubit>()
                          .toggleConfirmNewPasswordState();
                    },
                  ),
                ],
              ),
              const SizedBox(height: 10.0),

              TextFormField(
                controller: confirmPasswordController,
                textInputAction: TextInputAction.done,
                obscureText: !state.isConfirmNewPasswordShown,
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
              const SizedBox(height: 15.0),
            ],
          ),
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
