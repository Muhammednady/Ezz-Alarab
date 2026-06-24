import 'package:ezzalarab/data/providers/business/profile_vendor.dart';
import 'package:ezzalarab/data/repositories/business/profile_vendor.dart';
import 'package:ezzalarab/logic/cubit/business_profile/business_profile_cubit.dart';
import 'package:ezzalarab/logic/cubit/jobs/job_list.dart/jobs_list_cubit.dart';
import 'package:ezzalarab/logic/cubit/vendor_profile/vendor_profile_cubit.dart';
import 'package:ezzalarab/presentation/screens/Business/profile/edit_business_profile.dart';
import 'package:ezzalarab/presentation/screens/Business/profile/widget/Business_selector_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/app_images_path.dart';
import 'package:ezzalarab/constants/app_pages_names.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/core/classes/cache_helper.dart';
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:ezzalarab/core/functions/show_toast.dart';
import 'package:ezzalarab/core/functions/black_loading.dart';
import 'package:ezzalarab/presentation/widgets/dotted_line_widget.dart';
import 'package:svg_flutter/svg_flutter.dart';
import 'package:toastification/toastification.dart';
import 'package:url_launcher/url_launcher.dart';

class BusinessProfileScreen extends StatefulWidget {
  const BusinessProfileScreen({super.key});

  @override
  State<BusinessProfileScreen> createState() => _BusinessProfileScreenState();
}

class _BusinessProfileScreenState extends State<BusinessProfileScreen> {
  late final BusinessProfileCubit _businessProfileCubit;
  JobsListCubit? _jobsListCubit;

  @override
  void initState() {
    _businessProfileCubit = context.read<BusinessProfileCubit>();
    _businessProfileCubit.getBusinessAccounts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: Text(
          translateLang(context, "Business_profile"),
          style: AppTextStyles.styles18w700,
        ),
        centerTitle: true,
        backgroundColor: AppColors.backgroundColor,
        leading: const SizedBox.shrink(),
      ),
      body: BlocConsumer<BusinessProfileCubit, BusinessProfileState>(
        listener: (context, state) {
          // Switch Business Listeners
          if (state is SwitchBusinessSuccess) {
            showToast(
              context,
              title: translateLang(context, "success"),
              desc:
                  state.switchBusinessModel.message ??
                  'Business switched successfully',
              type: ToastificationType.success,
            );
          }
          if (state is SwitchBusinessFailure) {
            showToast(
              context,
              title: translateLang(context, "error"),
              desc: state.message,
              type: ToastificationType.error,
            );
          }

          // Get Business Accounts Listeners
          if (state is GetBusinessAccountsFailure) {
            showToast(
              context,
              title: translateLang(context, "error"),
              desc: state.message,
              type: ToastificationType.error,
            );
          }

          // Switch to User Listeners
          if (state is SwitchToUserSuccess) {
            showToast(
              context,
              title: translateLang(context, "success"),
              desc: translateLang(context, "Switched_to_user_mode"),
              type: ToastificationType.success,
            );
            CacheHelper.storeRole(false);

            Navigator.pushNamedAndRemoveUntil(
              context,
              AppPagesNames.HOMEPAGE,
              (route) => false,
              // arguments: CacheHelper.getRole(),
              arguments: false,
            );
          }
          if (state is SwitchToUserFailure) {
            showToast(
              context,
              title: translateLang(context, "error"),
              desc: state.message,
              type: ToastificationType.error,
            );
          }

          // Logout Listeners
          if (state is BusinessProfileLoadingLoggedOut) {
            showLoadingDialogue(
              context,
              text: translateLang(context, "logging_out...."),
            );
          }
          if (state is BusinessProfileSuccessLoggedOut) {
            Navigator.of(context).pop(); // Close loading dialog
            showToast(
              context,
              title: "success",
              desc: translateLang(context, "logout_success"),
              type: ToastificationType.success,
            );
            Navigator.of(
              context,
            ).pushNamedAndRemoveUntil(AppPagesNames.LOGIN, (_) => false);
          }
          if (state is BusinessProfileFailureLoggedOut) {
            Navigator.of(context).pop(); // Close loading dialog
            showToast(
              context,
              title: "error",
              desc: translateLang(context, "logout_failed"),
              type: ToastificationType.error,
            );
          }
        },
        builder: (context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 15.0),

              // ✅ Business Selector Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: () {
                  if (state is GetBusinessAccountsLoading) {
                    return Container(
                      height: 100,
                      child: Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primaryColor,
                        ),
                      ),
                    );
                  }

                  if (state is GetBusinessAccountsSuccess) {
                    if (state.selectedBusiness == null) {
                      return _buildSelectBusinessPrompt(context, state);
                    }

                    return BusinessSelector(
                      selectedBusiness: state.selectedBusiness,
                      allBusinesses: [
                        if (state.selectedBusiness != null)
                          state.selectedBusiness!,
                        ...state.otherBusinesses,
                      ],
                      onBusinessSelected: (business) {
                        context.read<BusinessProfileCubit>().switchBusiness(
                          business,
                        );
                        context.read<JobsListCubit>().refresh();
                      },
                      onAddNewBusiness: () {},
                    );
                  }

                  if (state is GetBusinessAccountsFailure) {
                    return Container(
                      height: 100,
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            state.message,
                            style: AppTextStyles.styles14w500.copyWith(
                              color: Colors.red,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          TextButton(
                            onPressed: () {
                              context
                                  .read<BusinessProfileCubit>()
                                  .getBusinessAccounts();
                            },
                            child: Text(
                              translateLang(context, 'Retry'),
                              style: AppTextStyles.styles14w500.copyWith(
                                color: AppColors.primaryColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return const SizedBox.shrink();
                }(),
              ),

              const SizedBox(height: 15.0),

              // ✅ Profile Content
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(24.0),
                      topRight: Radius.circular(24.0),
                    ),
                    border: Border.all(
                      color: AppColors.borderColor,
                      width: 1.0,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 20.0),
                          Text(
                            translateLang(context, "Account_setting"),
                            style: AppTextStyles.styles18w700,
                          ),
                          ProfileWidget(
                            image: AppImages.pencil,
                            field: translateLang(
                              context,
                              "Business_information",
                            ),
                            onPressed: () {
                              if (CacheHelper.userToken == null) return;
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (context) => BlocProvider(
                                        create:
                                            (context) => VendorProfileCubit(
                                              VendorProfileRepository(
                                                vendorProfileProvider:
                                                    VendorProfileProvider(),
                                              ),
                                            )..getVendorProfile(),
                                        child: EditBusinessProfileScreen(),
                                      ),
                                ),
                              );
                            },
                          ),
                          const DottedLineWidget(width: double.infinity),
                          // ProfileWidget(
                          //   image: AppImages.settings,
                          //   field: translateLang(context, "settings"),
                          //   onPressed: () {
                          //     if (CacheHelper.userToken == null) return;
                          //     Navigator.pushNamed(
                          //       context,
                          //       AppPagesNames.SETTINGS,
                          //     );
                          //   },
                          // ),
                          // const DottedLineWidget(width: double.infinity),
                          ProfileWidget(
                            image: AppImages.verification,
                            field: translateLang(context, "verification"),
                            onPressed: () {
                              if (CacheHelper.userToken == null) return;
                              Navigator.pushNamed(
                                context,
                                AppPagesNames.VERIFICATION,
                              );
                            },
                          ),
                          const DottedLineWidget(width: double.infinity),
                          // ProfileWidget(
                          //   image: AppImages.globe,
                          //   field: translateLang(context, "language"),
                          //   onPressed: () {
                          //     if (CacheHelper.userToken == null) return;
                          //     Navigator.pushNamed(
                          //       context,
                          //       AppPagesNames.LANGUAGE,
                          //     );
                          //   },
                          // ),
                          // const DottedLineWidget(width: double.infinity),
                          ProfileWidget(
                            image: AppImages.question_mark_circle,
                            field: translateLang(context, "help_feedback"),
                            onPressed: () {
                              if (CacheHelper.userToken == null) return;
                              Navigator.pushNamed(
                                context,
                                AppPagesNames.HELP_FEEDBACK,
                              );
                            },
                          ),
                          const SizedBox(height: 20.0),

                          // Switch to User Button
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              elevation: 0.0,
                              maximumSize: const Size(double.infinity, 60.0),
                              minimumSize: const Size(double.infinity, 60.0),
                              backgroundColor: AppColors.primaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30.0),
                              ),
                            ),
                            onPressed: () async {
                              context
                                  .read<BusinessProfileCubit>()
                                  .switchToUser();
                            },
                            label: BlocBuilder<
                              BusinessProfileCubit,
                              BusinessProfileState
                            >(
                              builder: (context, state) {
                                if (state is SwitchToUserLoading) {
                                  return SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        AppColors.white,
                                      ),
                                    ),
                                  );
                                }
                                return Text(
                                  translateLang(context, "Return_to_user"),
                                  style: AppTextStyles.styles16w700.copyWith(
                                    color: AppColors.white,
                                  ),
                                );
                              },
                            ),
                            icon: SvgPicture.asset(AppImages.user_switch),
                          ),

                          const SizedBox(height: 10.0),

                          // Logout Button
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              elevation: 0.0,
                              maximumSize: const Size(double.infinity, 60.0),
                              minimumSize: const Size(double.infinity, 60.0),
                              backgroundColor: const Color(0xFFFEF3F2),
                              side: const BorderSide(
                                width: 1.0,
                                color: Color(0xFFFECDCA),
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30.0),
                              ),
                            ),
                            onPressed: () {
                              context.read<BusinessProfileCubit>().logout();
                            },
                            label: Text(
                              translateLang(context, "logout"),
                              style: AppTextStyles.styles16w700.copyWith(
                                color: AppColors.amberColor,
                              ),
                            ),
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
                                  radius:
                                      MediaQuery.of(context).size.width * 0.05,
                                  backgroundImage:
                                      Image.asset(AppImages.mindlogo).image,
                                ),
                              ),
                              // const SizedBox(width: 5.0),
                              // CircleAvatar(
                              //   radius:
                              //       MediaQuery.of(context).size.width * 0.05,
                              //   backgroundImage:
                              //       Image.asset(AppImages.mindlogo).image,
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
          );
        },
      ),
    );
  }

  Widget _buildSelectBusinessPrompt(
    BuildContext context,
    GetBusinessAccountsSuccess state,
  ) {
    if (state.otherBusinesses.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          children: [
            Icon(
              Icons.business_outlined,
              size: 64,
              color: Colors.grey.shade300,
            ),
            const SizedBox(height: 16),
            Text(
              translateLang(context, 'No_business_found'),
              style: AppTextStyles.styles18w700,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              translateLang(context, 'Create_your_first_business'),
              style: AppTextStyles.styles14w500.copyWith(
                color: Colors.grey.shade600,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Icon(
            Icons.business_center_outlined,
            size: 64,
            color: AppColors.primaryColor.withOpacity(0.5),
          ),
          const SizedBox(height: 16),
          Text(
            translateLang(context, 'Select_Your_Business'),
            style: AppTextStyles.styles18w700,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            translateLang(context, 'Choose_business_to_continue'),
            style: AppTextStyles.styles14w500.copyWith(
              color: Colors.grey.shade600,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {
              _showBusinessSelectionDialog(context, state);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(Icons.business),
            label: Text(
              translateLang(context, 'Select_Business'),
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  void _showBusinessSelectionDialog(
    BuildContext context,
    GetBusinessAccountsSuccess state,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder:
          (context) => BusinessPopup(
            selectedBusiness: null,
            allBusinesses: state.otherBusinesses,
            onBusinessSelected: (business) {
              context.read<BusinessProfileCubit>().switchBusiness(business);
              Navigator.pop(context);
            },
            onAddNewBusiness: () {},
            isLoading: false,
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
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 30.0),
        child: Row(
          children: [
            SvgPicture.asset(image, height: 25.0, width: 25.0),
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
