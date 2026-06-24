import 'dart:io';
import 'dart:math' as math;

import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/app_images_path.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/core/functions/contacts.dart';
import 'package:ezzalarab/core/functions/show_toast.dart';
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:ezzalarab/data/models/jobs/get_jobs.dart';
import 'package:ezzalarab/data/models/job_details_model.dart';
import 'package:ezzalarab/logic/cubit/home_pages/jobs/jobs_cubit.dart';
import 'package:ezzalarab/core/classes/guest_mode_helper.dart';
import 'package:ezzalarab/presentation/widgets/auth/custom_elevated_btn.dart';
import 'package:ezzalarab/presentation/widgets/back_btn.dart';
import 'package:ezzalarab/presentation/widgets/custom_appbar.dart';
import 'package:ezzalarab/presentation/widgets/dotted_line_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:svg_flutter/svg_flutter.dart';
import 'package:toastification/toastification.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';

class JobDetailsScreen extends StatefulWidget {
  const JobDetailsScreen({super.key});

  @override
  State<JobDetailsScreen> createState() => _JobDetailsScreenState();
}

class _JobDetailsScreenState extends State<JobDetailsScreen> {
  int? jobId;
  bool isLoading = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final args = ModalRoute.of(context)!.settings.arguments;

      if (args is Job) {
        jobId = args.id;
      } else if (args is int) {
        jobId = args;
      }

      if (jobId != null) {
        context.read<JobsCubit>().getJobDetails(jobId: jobId!);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: BlocConsumer<JobsCubit, JobsState>(
        listener: (context, state) {
          if (state is ApplyJobSuccessState) {
            showToast(
              context,
              title: "",
              desc: translateLang(context, "job_apply_success"),
              type: ToastificationType.success,
            );
            Navigator.of(context).pop();
          }

          if (state is ApplyJobFailureState) {
            showToast(
              context,
              title: "",
              desc: state.error,
              type: ToastificationType.error,
            );
            Navigator.of(context).pop();
          }
        },
        buildWhen:
            (previous, current) =>
                current is GetJobsLoadingState ||
                current is GetJobDetailsSuccessState ||
                current is GetJobDetailsFailureState,
        builder: (context, state) {
          if (state is GetJobDetailsLoadingState) {
            return Scaffold(
              appBar: FixedLeadingAppBar(),
              body: Center(
                child: CircularProgressIndicator(color: AppColors.primaryColor),
              ),
            );
          }

          if (state is GetJobDetailsFailureState) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 60,
                    color: AppColors.redColor,
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      state.error,
                      style: AppTextStyles.styles16w400,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 16),
                  CustomElevatedButton(
                    fun: () {
                      if (jobId != null) {
                        context.read<JobsCubit>().getJobDetails(jobId: jobId!);
                      }
                    },
                    height: 50.0,
                    background: AppColors.primaryColor,
                    text: translateLang(context, "retry"),
                  ),
                ],
              ),
            );
          }

          if (state is GetJobDetailsSuccessState) {
            final job = state.jobDetails;

            return Stack(
              children: [
                CustomScrollView(
                  slivers: [
                    SliverAppBar(
                      expandedHeight: height * 0.3,
                      leading: const SizedBox.shrink(),
                      backgroundColor: AppColors.primaryColor,
                      flexibleSpace: FlexibleSpaceBar(
                        background: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(AppImages.pattern),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Column(
                            spacing: 10.0,
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(5.0),
                                decoration: BoxDecoration(
                                  color: AppColors.white,
                                  borderRadius: BorderRadius.circular(16.0),
                                ),
                                child: NetworkImageWidget(
                                  height: 80.0,
                                  width: 80.0,
                                  imageUrl: job.logo ?? '',
                                  errorColor: AppColors.primaryColor,
                                ),
                              ),
                              Text(
                                job.jobTitle ?? '',
                                style: AppTextStyles.styles18w700.copyWith(
                                  color: AppColors.white,
                                ),
                              ),
                              RichText(
                                text: TextSpan(
                                  text: job.vendorName ?? '',
                                  style: AppTextStyles.styles16w400.copyWith(
                                    color: AppColors.white,
                                  ),
                                  children: [
                                    TextSpan(
                                      text: "   ",
                                      style: AppTextStyles.styles16w400
                                          .copyWith(color: AppColors.lightGrey),
                                    ),
                                    TextSpan(
                                      text: job.stateName ?? '',
                                      style: AppTextStyles.styles16w400
                                          .copyWith(color: AppColors.heavyGrey),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: height * 0.02),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.only(top: 10.0),
                      sliver: SliverToBoxAdapter(
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(horizontal: 15.0),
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
                          child: Column(
                            spacing: 15.0,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox.shrink(),
                              Center(
                                child: Container(
                                  height: 4.0,
                                  width: 36.0,
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 4.0,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.lightGrey,
                                    borderRadius: BorderRadius.circular(2.0),
                                  ),
                                ),
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildInfoCard(
                                      context,
                                      translateLang(context, "job_type"),
                                      job.jobType ?? '-----',
                                    ),
                                  ),
                                  const SizedBox(width: 20.0),
                                  Expanded(
                                    child: _buildInfoCard(
                                      context,
                                      translateLang(context, "salary"),
                                      job.salaryRange ?? '0.0\$',
                                    ),
                                  ),
                                ],
                              ),
                              DottedLineWidget(width: double.infinity),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SvgPicture.asset(
                                    AppImages.locationMarker,
                                    height: 20.0,
                                    width: 20.0,
                                    fit: BoxFit.cover,
                                  ),
                                  const SizedBox(width: 5.0),
                                  Expanded(
                                    child: Text(
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      "${job.stateName ?? '---'}",
                                      style: AppTextStyles.styles16w400
                                          .copyWith(
                                            color: AppColors.black,
                                            fontFamily: AppTextStyles.ibmArabic,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 1.0),
                              DottedLineWidget(width: double.infinity),
                              _buildActionsRow(context, job),
                              const SizedBox(height: 1.0),
                              Text(
                                textAlign: TextAlign.left,
                                translateLang(context, "description"),
                                style: AppTextStyles.styles18w700.copyWith(
                                  fontFamily: AppTextStyles.ibmArabic,
                                ),
                              ),
                              Text(
                                job.description ?? '',
                                maxLines: state.descLinesNumber,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.styles17w400.copyWith(
                                  color: const Color(0xFF191D23),
                                ),
                              ),
                              ShowMoreLessWidget(
                                title:
                                    state.descLinesNumber == 2
                                        ? translateLang(context, "show_more")
                                        : translateLang(context, "show_less"),
                                onPressed: () {
                                  context
                                      .read<JobsCubit>()
                                      .changeDescLinesNumber();
                                },
                                image: AppImages.belowArrow,
                              ),
                              Text(
                                translateLang(context, "upload_resume"),
                                style: AppTextStyles.styles18w700,
                              ),
                              CustomFileWidget(
                                resume: state.file,
                                onTap: () {
                                  context.read<JobsCubit>().uploadResume();
                                },
                              ),
                              _BuildSubmitButtonSection(job: job),

                              const SizedBox(height: 20.0),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Positioned(
                  top: 50.0,
                  left: 20.0,
                  child: AppBackButton(space: 0.0, size: 40.0),
                ),
              ],
            );
          }

          return Center(child: Text(translateLang(context, "no_data")));
        },
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context, String title, String value) {
    return Container(
      padding: const EdgeInsets.all(10.0),
      decoration: BoxDecoration(
        color: AppColors.receiverColor,
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(title, style: AppTextStyles.styles16w700),
          const SizedBox(height: 10.0),
          Text(
            value,
            style: AppTextStyles.styles14w400.copyWith(
              color: AppColors.primaryColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionsRow(BuildContext context, JobDetails job) {
    final cubit = context.read<JobsCubit>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(
          cubit.localActions.length,
          (index) => InkWell(
            onTap: () async {
              final actionTitle = cubit.localActions[index].title.toLowerCase();

              // Website Action
              if (actionTitle == "website") {
                if (job.vendor?.website != null &&
                    job.vendor!.website!.isNotEmpty) {
                  if (await canLaunchUrl(Uri.parse(job.vendor!.website!))) {
                    _showAvailableSheet(context, job.vendor!.website!);
                    return;
                  }
                }
                if (mounted) {
                  _showUnavailableSheet(context);
                }
              }

              // Share Action
              if (actionTitle == "share") {
                final deepLink =
                    Uri(
                      scheme: "https",
                      host: "ezzalarabs.com",
                      pathSegments: ["api", "job", job.id.toString()],
                    ).toString();

                final params = ShareParams(text: "Job URL: $deepLink");

                await SharePlus.instance.share(params);
              }

              // Messages (WhatsApp) Action
              if (actionTitle == "messages") {
                final phone =
                    job.vendor?.contact?.whatsapp ??
                    job.vendor?.contact?.phone ??
                    '01153661128';
                openWhatsApp(
                  phone,
                  "Hi, I'm interested in the ${job.jobTitle ?? 'job position'}",
                );
              }

              // Call Action
              if (actionTitle == "call") {
                if (job.vendor?.contact?.phone != null) {
                  callNumber(job.vendor!.contact!.phone!);
                } else {
                  showToast(
                    context,
                    title: "",
                    desc: translateLang(context, "phone_not_available"),
                    type: ToastificationType.error,
                  );
                }
              }

              // Direction Action
              if (actionTitle == "direction") {
                if (job.vendor?.location != null) {
                  final lat = double.tryParse(
                    job.vendor!.location!.lat?.toString() ?? '',
                  );
                  final lng = double.tryParse(
                    job.vendor!.location!.lng?.toString() ?? '',
                  );

                  print("Location coordinates: $lat, $lng");

                  if (lat != null && lng != null) {
                    try {
                      await openMaps(
                        lat,
                        lng,
                        job.vendorName ?? "Job Location",
                      );
                    } catch (e) {
                      if (mounted) {
                        _showUnavailableSheet(context);
                      }
                    }
                  } else {
                    _showUnavailableSheet(context);
                  }
                } else {
                  _showUnavailableSheet(context);
                }
              }
            },
            child: Column(
              children: [
                SvgPicture.asset(cubit.localActions[index].icon),
                const SizedBox(height: 5.0),
                Text(
                  translateLang(context, cubit.localActions[index].title),
                  style: AppTextStyles.styles14w500.copyWith(
                    color: AppColors.black,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showAvailableSheet(BuildContext context, String websiteUrl) {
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
                    onTap: () => Navigator.pop(context),
                    child: SvgPicture.asset(AppImages.close),
                  ),
                  const Spacer(),
                ],
              ),
              SvgPicture.asset(AppImages.available),
              Text(
                translateLang(context, "avlb_webs"),
                softWrap: true,
                textWidthBasis: TextWidthBasis.parent,
                style: AppTextStyles.styles18w500,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Text(
                  textAlign: TextAlign.center,
                  translateLang(context, "rest_web_dec"),
                  style: AppTextStyles.styles16w400,
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: CustomElevatedButton(
                      fun: () => Navigator.pop(context),
                      height: 50.0,
                      background: const Color(0xFFF3F4F6),
                      foreground: AppColors.black,
                      text: translateLang(context, "cancel"),
                    ),
                  ),
                  const SizedBox(width: 10.0),
                  Expanded(
                    child: CustomElevatedButton(
                      fun: () async {
                        Navigator.pop(context);
                        await launchUrl(
                          Uri.parse(websiteUrl),
                          mode: LaunchMode.externalApplication,
                        );
                      },
                      height: 50.0,
                      background: AppColors.primaryColor,
                      text: translateLang(context, "confirm"),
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

  void _showUnavailableSheet(BuildContext context) {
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
                    onTap: () => Navigator.pop(context),
                    child: SvgPicture.asset(AppImages.close),
                  ),
                  const Spacer(),
                ],
              ),
              SvgPicture.asset(AppImages.unavailable),
              Text(
                translateLang(context, "unavlb_webs"),
                style: AppTextStyles.styles18w500,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Text(
                  textAlign: TextAlign.center,
                  translateLang(context, "rest_web_dec_not_avl"),
                  style: AppTextStyles.styles16w400,
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: CustomElevatedButton(
                      fun: () => Navigator.pop(context),
                      height: 50.0,
                      background: const Color(0xFFF3F4F6),
                      foreground: AppColors.black,
                      text: translateLang(context, "cancel"),
                    ),
                  ),
                  const SizedBox(width: 10.0),
                  Expanded(
                    child: CustomElevatedButton(
                      fun: () => Navigator.pop(context),
                      height: 50.0,
                      background: AppColors.redColor,
                      text: translateLang(context, "back"),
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
}

class _BuildSubmitButtonSection extends StatelessWidget {
  final JobDetails job;

  const _BuildSubmitButtonSection({Key? key, required this.job})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<JobsCubit, JobsState>(
      buildWhen:
          (previous, current) =>
              current is ApplyJobLoadingState ||
              current is ApplyJobSuccessState ||
              current is ApplyJobFailureState ||
              current is GetJobDetailsSuccessState,
      builder: (context, state) {
        if (state is ApplyJobLoadingState) {
          return const Center(child: CircularProgressIndicator());
        }

        return CustomElevatedButton(
          fun: () => _submitJob(context, state, job),
          height: 50.0,
          background: AppColors.primaryColor,
          text: translateLang(context, "apply_now"),
        );
      },
    );
  }

  void _submitJob(BuildContext context, JobsState state, JobDetails job) {
    if (GuestModeHelper.isGuest()) {
      GuestModeHelper.showLoginRequiredDialog(
        context,
        message: translateLang(context, "sign_in_to_apply"),
      );
      return;
    }

    if (state.file == null) {
      showToast(
        context,
        title: "",
        desc: translateLang(context, "Plz_upload_cv"),
        type: ToastificationType.warning,
      );
      return;
    }

    context.read<JobsCubit>().submitJob(state.file!, job.id!);
  }
}

// ================== Helper Widgets ==================

class ShowMoreLessWidget extends StatelessWidget {
  final String title;
  final String image;
  final VoidCallback onPressed;

  const ShowMoreLessWidget({
    super.key,
    required this.title,
    required this.onPressed,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: AppTextStyles.styles16w500.copyWith(
                color: AppColors.primaryColor,
              ),
            ),
            const SizedBox(width: 5.0),
            title == translateLang(context, "show_more")
                ? SvgPicture.asset(
                  image,
                  height: 20.0,
                  width: 20.0,
                  fit: BoxFit.fill,
                  color: AppColors.primaryColor,
                )
                : Transform.rotate(
                  angle: math.pi / 1.0,
                  child: SvgPicture.asset(
                    image,
                    height: 20.0,
                    width: 20.0,
                    fit: BoxFit.fill,
                    color: AppColors.primaryColor,
                  ),
                ),
          ],
        ),
      ),
    );
  }
}

class CustomFileWidget extends StatelessWidget {
  final File? resume;
  final VoidCallback onTap;

  const CustomFileWidget({Key? key, required this.resume, required this.onTap})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15.0),
      decoration: BoxDecoration(
        border: Border.all(width: 1.0, color: AppColors.lightGrey),
        borderRadius: const BorderRadius.all(Radius.circular(16.0)),
      ),
      child: Column(
        spacing: 10.0,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SvgPicture.asset(AppImages.upload),
          Text(
            textAlign: TextAlign.center,
            resume == null
                ? translateLang(context, "upload_cv")
                : resume!.path.split('/').last,
            style: AppTextStyles.styles16w500.copyWith(color: AppColors.black),
          ),
          IconButton.filled(
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll<Color>(
                AppColors.primaryColor,
              ),
              shape: WidgetStatePropertyAll<OutlinedBorder>(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
              ),
            ),
            onPressed: onTap,
            icon: Icon(Icons.add, color: AppColors.white),
          ),
        ],
      ),
    );
  }
}

class NetworkImageWidget extends StatelessWidget {
  final double height;
  final double width;
  final String imageUrl;
  final Color errorColor;

  const NetworkImageWidget({
    Key? key,
    required this.height,
    required this.width,
    required this.imageUrl,
    required this.errorColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Image.network(
      imageUrl,
      height: height,
      width: width,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          height: height,
          width: width,
          color: errorColor.withOpacity(0.1),
          child: Icon(Icons.business, color: errorColor, size: 40),
        );
      },
    );
  }
}
