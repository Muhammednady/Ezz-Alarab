import 'package:ezzalarab/core/functions/show_toast.dart';
import 'package:ezzalarab/logic/cubit/settings/settings_cubit.dart';
import 'package:ezzalarab/presentation/widgets/custom_appbar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_images_path.dart';
import '../../../constants/app_pages_names.dart';
import '../../../constants/text_styles.dart';
import '../../../core/functions/translate.dart';
import '../auth/login.dart';
import '../home_page/profile.dart';
import '../../widgets/auth/custom_elevated_btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: FixedLeadingAppBar(),
      body: Column(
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
                      translateLang(context, "settings"),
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
                child: SingleChildScrollView(
                  child: Column(
                    //spacing: 15.0,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20.0),
                      ProfileWidget(
                        image: AppImages.bell,
                        field: translateLang(context, "notification_settings"),
                        onPressed: () {
                          // Navigator.of(
                          //   context,
                          // ).pushNamed(AppPagesNames.NOTIFICATIONS);
                        },
                      ),
                      DottedLineWidget(width: double.infinity),
                      ProfileWidget(
                        image: AppImages.lock_closed,
                        field: translateLang(context, "password_manager"),
                        onPressed: () {
                          Navigator.of(
                            context,
                          ).pushNamed(AppPagesNames.PASSWORD_MANAGER);
                        },
                      ),
                      DottedLineWidget(width: double.infinity),
                      ProfileWidget(
                        image: AppImages.trash,
                        field: translateLang(context, "delete_account"),
                        onPressed: () {
                          _showDeleteAccount(
                            context,
                            context.read<SettingsCubit>(),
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
    );
  }

  void _showDeleteAccount(context, SettingsCubit settingsCubit) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      constraints: const BoxConstraints(maxHeight: 345),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 16.0),
          child: Column(
            spacing: 10.0,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                height: 4.0,
                width: 36.0,
                margin: const EdgeInsets.symmetric(vertical: 20.0),
                decoration: BoxDecoration(
                  color: AppColors.lightGrey,
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),
              Row(
                children: [
                  const SizedBox(width: 20.0),
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: SvgPicture.asset(AppImages.close),
                  ),
                  const Spacer(),
                ],
              ),
              SvgPicture.asset(AppImages.deleteAccount),

              Text(
                translateLang(context, "delete_account"),
                softWrap: true,
                textWidthBasis: TextWidthBasis.parent,
                style: AppTextStyles.styles18w500,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: Text(
                  textAlign: TextAlign.center,
                  translateLang(context, "del_account_dec"),
                  style: AppTextStyles.styles16w400,
                ),
              ),

              Row(
                children: [
                  Expanded(
                    child: CustomElevatedButton(
                      fun: () {
                        Navigator.pop(context);
                      },
                      height: 50.0,
                      background: Color(0xFFF3F4F6),
                      foreground: AppColors.black,
                      text: translateLang(context, "cancel"),
                    ),
                  ),
                  const SizedBox(width: 10.0),
                  Expanded(
                    child: CustomElevatedButton(
                      fun: () {
                        _showPasswordDialog(context, settingsCubit);
                      },
                      height: 50.0,
                      background: AppColors.redColor,
                      text: translateLang(context, "delete"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  /// Shows password input dialog after pressing "Delete"
  void _showPasswordDialog(BuildContext context, SettingsCubit settingsCubit) {
    final TextEditingController passwordController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            translateLang(context, "enter_password"),
            style: AppTextStyles.styles18w500,
          ),
          content: Form(
            key: formKey,
            child: TextFormField(
              controller: passwordController,
              obscureText: true,
              textInputAction: TextInputAction.done,
              style: AppTextStyles.styles14w500Label,
              decoration: InputDecoration(
                labelStyle: AppTextStyles.styles14w500Label,
                hintText: translateLang(context, "password"),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 14,
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return translateLang(context, "password_required");
                }
                return null;
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: Text(
                translateLang(context, "cancel"),
                style: const TextStyle(color: Colors.grey),
              ),
            ),
            BlocConsumer<SettingsCubit, SettingsState>(
              bloc: settingsCubit,
              listener: (context, state) {
                if (state is DeleteAccountSuccessState) {
                  showToast(
                    context,
                    title: "",
                    desc: translateLang(context, "account_deleted_success"),
                    type: ToastificationType.success,
                  );
                  Navigator.pop(context);
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppPagesNames.LOGIN,
                    (_) => false,
                  );
                }
                if (state is DeleteAccountErrorState) {
                  showToast(
                    context,
                    title: "",
                    desc: state.message,
                    type: ToastificationType.error,
                  );
                }
              },
              builder: (context, state) {
                if (state is DeleteAccountLoadingState) {
                  return SizedBox(
                    width: 150,

                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.redColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      final password = passwordController.text.trim();

                      settingsCubit.deleteAccount(password);
                    }
                  },
                  child: Text(
                    translateLang(context, "confirm_delete"),
                    style: const TextStyle(color: Colors.white),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
