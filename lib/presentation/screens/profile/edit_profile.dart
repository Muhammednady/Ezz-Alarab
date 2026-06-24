import 'package:ezzalarab/presentation/widgets/custom_appbar.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_images_path.dart';
import '../../../constants/text_styles.dart';
import '../../../core/classes/cache_helper.dart';
import '../../../core/classes/validations.dart';
import '../../../core/functions/black_loading.dart';
import '../../../core/functions/show_toast.dart';
import '../../../core/functions/translate.dart';
import '../../../logic/cubit/edit_profile/edit_profile_cubit.dart';
import '../../widgets/auth/custom_elevated_btn.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:toastification/toastification.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _namecntroller = TextEditingController();
  final _emailcntroller = TextEditingController();
  final _passwordcntroller = TextEditingController();
  final _phonecntroller = TextEditingController();
  final _formkey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<EditProfileCubit>().getProfileInfo();
    });
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: FixedLeadingAppBar(),
      body: BlocListener<EditProfileCubit, EditProfileState>(
        listener: (context, state) {
          if (state is GetProfileLoadingState) {
            showLoadingDialogue(
              context,
              text: translateLang(context, "loading...."),
            );
          }

          if (state is GetProfileFailureState) {
            Navigator.of(context).pop();
          }

          if (state is GetProfileSuccessState) {
            Navigator.of(context).pop();
            _emailcntroller.text = state.userInfo.email ?? "";
            _namecntroller.text = state.userInfo.name ?? "";
            _phonecntroller.text = state.userInfo.phone ?? "";
           // Navigator.of(context).pop();
          }

          if (state is UpdateAvatarSuccessState) {
            showToast(
              context,
              title: translateLang(context, "success"),
              desc: translateLang(context, "avatar_updated_successfully"),
              type: ToastificationType.success,
            );
          }

          if (state is UpdateAvatarFailureState) {
            showToast(
              context,
              title: translateLang(context, "error"),
              desc: state.message,
              type: ToastificationType.error,
            );
          }
        },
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
                        translateLang(context, "edit_profile"),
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
                      spacing: 15.0,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: height * 0.01),

                        // Avatar Section
                        BlocBuilder<EditProfileCubit, EditProfileState>(
                          builder: (context, state) {
                            return Center(
                              child: Stack(
                                alignment: Alignment.bottomRight,
                                children: [
                                  Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      // عرض الصورة
                                      ClipOval(
                                        child: Container(
                                          height: 100.0,
                                          width: 100.0,
                                          color: AppColors.borderColor
                                              .withOpacity(0.1),
                                          child: _buildAvatarImage(state),
                                        ),
                                      ),
                                      // Loading indicator
                                      if (state is UpdateAvatarLoadingState)
                                        CircularProgressIndicator.adaptive(),
                                    ],
                                  ),
                                  // زر الكاميرا
                                  InkWell(
                                    onTap: () {
                                      if (state is! UpdateAvatarLoadingState) {
                                        context
                                            .read<EditProfileCubit>()
                                            .selectAvatar();
                                      }
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(5.0),
                                      decoration: BoxDecoration(
                                        color: AppColors.white,
                                        shape: BoxShape.circle,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black12,
                                            blurRadius: 4,
                                            offset: Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: SvgPicture.asset(
                                        AppImages.camera,
                                        height: 25.0,
                                        width: 25.0,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),

                        // إذا تم اختيار صورة جديدة، عرض أزرار الحفظ والإلغاء
                        BlocBuilder<EditProfileCubit, EditProfileState>(
                          builder: (context, state) {
                            if (state.selectedAvatar != null &&
                                state is! UpdateAvatarLoadingState) {
                              return Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  TextButton.icon(
                                    onPressed: () {
                                      context
                                          .read<EditProfileCubit>()
                                          .uploadAvatar();
                                    },
                                    icon: Icon(
                                      Icons.check,
                                      color: Colors.green,
                                    ),
                                    label: Text(
                                      translateLang(context, "save_avatar"),
                                      style: TextStyle(color: Colors.green),
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  TextButton.icon(
                                    onPressed: () {
                                      context
                                          .read<EditProfileCubit>()
                                          .cancelAvatarSelection();
                                    },
                                    icon: Icon(Icons.close, color: Colors.red),
                                    label: Text(
                                      translateLang(context, "cancel"),
                                      style: TextStyle(color: Colors.red),
                                    ),
                                  ),
                                ],
                              );
                            }
                            return SizedBox.shrink();
                          },
                        ),

                        // Form
                        Form(
                          key: _formkey,
                          child: Column(
                            spacing: 10,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Name Field
                              Text(
                                textAlign: TextAlign.left,
                                translateLang(context, "name"),
                                style: AppTextStyles.styles14w700,
                              ),
                              TextFormField(
                                controller: _namecntroller,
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
                                  hintStyle: AppTextStyles.styles14w500,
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

                              SizedBox(height: height * 0.001),

                              // Email Field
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
                              TextFormField(
                                controller: _emailcntroller,
                                textInputAction: TextInputAction.done,
                                keyboardType: TextInputType.emailAddress,
                                autofillHints: const [AutofillHints.email],
                                style: AppTextStyles.styles14w500Label,
                                validator:
                                    (value) => Validations.validateEmail(
                                      context,
                                      value,
                                    ),
                                decoration: InputDecoration(
                                  hintText: 'ezzelarab@framcreative.com',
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

                              SizedBox(height: height * 0.001),

                              // Password Field - يظهر فقط عند تغيير الإيميل
                              BlocBuilder<EditProfileCubit, EditProfileState>(
                                builder: (context, state) {
                                  if (!state.isPasswordRequired) {
                                    return SizedBox.shrink();
                                  }
                                  return Column(
                                    children: [
                                      PasswordWidget(
                                        passwordController: _passwordcntroller,
                                      ),
                                      SizedBox(height: 5),
                                      Text(
                                        translateLang(
                                          context,
                                          "password_required_for_email_change",
                                        ),
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: AppColors.primaryColor,
                                          fontStyle: FontStyle.italic,
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ],
                          ),
                        ),

                        // Phone Field
                        Text(
                          translateLang(context, "phone_#"),
                          style: AppTextStyles.styles14w700,
                        ),
                        TextFormField(
                          controller: _phonecntroller,
                          //keyboardType: TextInputType.phone,
                          textInputAction: TextInputAction.done,
                          keyboardType: TextInputType.numberWithOptions(decimal: false),
                          autofillHints: const [AutofillHints.telephoneNumber],
                          style: AppTextStyles.styles14w500Label,

                          validator:
                              (value) =>
                                  Validations.validatePhone(context, value),
                          decoration: InputDecoration(
                            hintText: translateLang(context, "phone_#"),
                            hintStyle: AppTextStyles.styles14w500,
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

                        SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      persistentFooterButtons: [
        BlocConsumer<EditProfileCubit, EditProfileState>(
          listener: (context, state) {
            if (state is EditProfileSuccessState) {
              showToast(
                context,
                title: translateLang(context, "success"),
                desc: translateLang(context, "profile_edit_success"),
                type: ToastificationType.success,
              );
              Navigator.of(context).pop();
            }
            if (state is EditProfileFailureState) {
              showToast(
                context,
                title: translateLang(context, "error"),
                desc: state.message,
                type: ToastificationType.error,
              );
            }
          },
          builder: (context, state) {
            if (state is EditProfileLoadingState) {
              return Center(child: CircularProgressIndicator());
            }
            return CustomElevatedButton(
              fun: () {
                _editProfile();
              },
              background: AppColors.primaryColor,
              text: translateLang(context, "save"),
            );
          },
        ),
      ],
    );
  }

  // دالة لبناء صورة الأفاتار
  Widget _buildAvatarImage(EditProfileState state) {
    // إذا تم اختيار صورة جديدة
    if (state.selectedAvatar != null) {
      return Image.file(
        state.selectedAvatar!,
        fit: BoxFit.cover,
        width: 100,
        height: 100,
      );
    }

    // إذا كان هناك صورة محفوظة في الكاش
    if (CacheHelper.getAvatar() != null &&
        CacheHelper.getAvatar()!.isNotEmpty) {
      return FadeInImage(
        width: 100,
        height: 100,
        fit: BoxFit.cover,
        placeholder: AssetImage("assets/images/load_image.png"),
        image: NetworkImage(CacheHelper.getAvatar()!),
        imageErrorBuilder:
            (context, error, stackTrace) =>
                Icon(Icons.person, size: 50.0, color: AppColors.borderColor),
      );
    }

    // الصورة الافتراضية
    return Image.asset(AppImages.profileImage, fit: BoxFit.cover);
  }

  _editProfile() {
    if (_formkey.currentState!.validate()) {
      final cubit = context.read<EditProfileCubit>();

      // إذا كان الباسورد مطلوب وفارغ
      if (cubit.state.isPasswordRequired && _passwordcntroller.text.isEmpty) {
        showToast(
          context,
          title: translateLang(context, "error"),
          desc: translateLang(context, "password_required_for_email_change"),
          type: ToastificationType.error,
        );
        return;
      }

      cubit.editProfile(
        name: _namecntroller.text,
        email: _emailcntroller.text,
        password:
            cubit.state.isPasswordRequired ? _passwordcntroller.text : null,
        phone: _phonecntroller.text,
      );
    }
  }
}

class PasswordWidget extends StatelessWidget {
  final TextEditingController passwordController;
  const PasswordWidget({super.key, required this.passwordController});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EditProfileCubit, EditProfileState>(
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
                InkWell(
                  onTap: () {
                    context.read<EditProfileCubit>().togglePasswordState();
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
            TextFormField(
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
          ],
        );
      },
    );
  }
}
