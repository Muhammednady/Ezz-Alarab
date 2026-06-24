import 'package:ezzalarab/constants/app_pages_names.dart';
import 'package:ezzalarab/presentation/widgets/custom_appbar.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_images_path.dart';
import '../../../constants/text_styles.dart';
import '../../../core/classes/validations.dart';
import '../../../core/functions/show_toast.dart';
import '../../../core/functions/translate.dart';
import '../../../logic/cubit/settings/settings_cubit.dart';
import '../../widgets/auth/custom_elevated_btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:toastification/toastification.dart';

class PasswordManagerScreen extends StatefulWidget {
  const PasswordManagerScreen({super.key});

  @override
  State<PasswordManagerScreen> createState() => _PasswordManagerScreenState();
}

class _PasswordManagerScreenState extends State<PasswordManagerScreen> {
  final _currentpsswrdCntroller = TextEditingController();
  final _newpsswrdCntroller = TextEditingController();
  final _confirmpsswrdCntroller = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: FixedLeadingAppBar(),
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 15.0),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        translateLang(context, "passwords_manager"),
                        style: AppTextStyles.styles18w700.copyWith(
                          fontFamily: AppTextStyles.ibmArabic,
                        ),
                      ),
                      const Spacer(),
                    ],
                  ),
                  const SizedBox(height: 10.0),
                ],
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
                  child: BlocConsumer<SettingsCubit, SettingsState>(
                    listener: (context, state) {
                      if (state is ChangePasswordFailureState) {
                        showToast(
                          context,
                          title: "error",
                          desc: state.error,
                          type: ToastificationType.error,
                        );
                      }

                      if (state is ChangePasswordSuccessState) {
                        showToast(
                          context,
                          title: "success",
                          desc: state.response,
                          type: ToastificationType.success,
                        );
                        Navigator.of(context).pushNamedAndRemoveUntil(
                          AppPagesNames.LOGIN,
                          (_) => false,
                        );

                        // Navigator.of(context).pop();
                        // Navigator.of(context).pop();
                      }
                    },
                    builder: (context, state) {
                      return SingleChildScrollView(
                        child: Column(
                          //spacing: 15.0,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 20.0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  textAlign: TextAlign.left,
                                  translateLang(context, "current_password"),
                                  style: AppTextStyles.styles14w700,
                                ),
                                const Spacer(),
                                ShowPasswordWidget(
                                  isPasswordShown: state.isCurrentPasswordShown,
                                  onTap: () {
                                    context
                                        .read<SettingsCubit>()
                                        .toggleCurrentPasswordState();
                                  },
                                ),
                              ],
                            ),
                            const SizedBox(height: 10.0),

                            TextFormField(
                              controller: _currentpsswrdCntroller,
                              textInputAction: TextInputAction.done,
                              keyboardType: TextInputType.visiblePassword,
                              obscureText: !state.isCurrentPasswordShown,
                              autofillHints: const [AutofillHints.password],
                              style: AppTextStyles.styles14w500Label,
                              validator:
                                  (value) => Validations.validatePassword(
                                    context,
                                    value,
                                  ),
                              decoration: InputDecoration(
                                hintText: translateLang(
                                  context,
                                  "your_password",
                                ),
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
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () {},
                                child: Text(
                                  translateLang(context, "forget_password"),
                                  style: AppTextStyles.styles14w500.copyWith(
                                    color: AppColors.primaryColor,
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
                                  translateLang(context, "new_password"),
                                  style: AppTextStyles.styles14w700,
                                ),
                                const Spacer(),
                                ShowPasswordWidget(
                                  isPasswordShown: state.isNewPasswordShown,
                                  onTap: () {
                                    context
                                        .read<SettingsCubit>()
                                        .toggleNewPasswordState();
                                  },
                                ),
                              ],
                            ),
                            const SizedBox(height: 10.0),

                            TextFormField(
                              controller: _newpsswrdCntroller,
                              textInputAction: TextInputAction.done,
                              obscureText: state.isNewPasswordShown,
                              keyboardType: TextInputType.visiblePassword,
                              autofillHints: const [AutofillHints.password],
                              style: AppTextStyles.styles14w500Label,
                              validator:
                                  (value) => Validations.validatePassword(
                                    context,
                                    value,
                                  ),
                              decoration: InputDecoration(
                                hintText: translateLang(
                                  context,
                                  "your_password",
                                ),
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
                                    context
                                        .read<SettingsCubit>()
                                        .toggleConfirmPasswordState();
                                  },
                                ),
                              ],
                            ),
                            const SizedBox(height: 10.0),

                            TextFormField(
                              controller: _confirmpsswrdCntroller,
                              textInputAction: TextInputAction.done,
                              obscureText: state.isConfirmPasswordShown,
                              keyboardType: TextInputType.visiblePassword,
                              autofillHints: const [AutofillHints.password],
                              style: AppTextStyles.styles14w500Label,
                              validator:
                                  (value) =>
                                      Validations.validateConfirmPassword(
                                        context,
                                        value,
                                        _confirmpsswrdCntroller.text,
                                      ),
                              decoration: InputDecoration(
                                hintText: translateLang(
                                  context,
                                  "your_password",
                                ),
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
                            const SizedBox(height: 30.0),
                            state is ChangePasswordLoadingState
                                ? Center(child: CircularProgressIndicator())
                                : CustomElevatedButton(
                                  fun: () {
                                    _updatePassword();
                                  },
                                  background: AppColors.primaryColor,
                                  text: translateLang(context, "update"),
                                ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  _updatePassword() {
    if (_formKey.currentState!.validate()) {
      Map data = {
        "current_password": _currentpsswrdCntroller.text,
        "new_password": _newpsswrdCntroller.text,
        "new_password_confirmation": _confirmpsswrdCntroller.text,
      };
      context.read<SettingsCubit>().changePassword(data);
    }
  }
}

class PasswordFormWidget extends StatelessWidget {
  final TextEditingController formController;
  final String text;
  final String? Function(BuildContext, String?) validate;
  final bool isObsecure;

  const PasswordFormWidget({
    super.key,
    required this.formController,
    required this.text,
    required this.validate,
    required this.isObsecure,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: formController,
      keyboardType: TextInputType.visiblePassword,
      obscureText: isObsecure,
      textInputAction: TextInputAction.done,
      autofillHints: const [AutofillHints.password],
      style: AppTextStyles.styles14w500Label,
      validator: (value) => validate(context, value),
      decoration: InputDecoration(
        hintText: text,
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
          borderSide: BorderSide(color: AppColors.borderColor, width: 1.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50.0),
          borderSide: BorderSide(color: AppColors.borderColor, width: 1.0),
        ),
      ),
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
