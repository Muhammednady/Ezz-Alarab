import 'package:ezzalarab/presentation/screens/Business/job/widget/job_widget.dart';
import 'package:ezzalarab/presentation/widgets/custom_appbar.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_images_path.dart';
import '../../../../constants/app_pages_names.dart';
import '../../../../constants/text_styles.dart';
import '../../../../core/functions/translate.dart';
import '../../../../data/models/jobs/applied_jobs.dart';
import '../../../../logic/cubit/applied_jobs/applied_jobs_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:svg_flutter/svg_flutter.dart';

class AppliedJobsScreen extends StatefulWidget {
  const AppliedJobsScreen({super.key});

  @override
  State<AppliedJobsScreen> createState() => _AppliedJobsScreenState();
}

class _AppliedJobsScreenState extends State<AppliedJobsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AppliedJobsCubit>().getAppliedJobs();
  }

  @override
  Widget build(BuildContext context) {
    //final height = MediaQuery.of(context).size.height;
    //final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: FixedLeadingAppBar(
        title: translateLang(context, "applied_jobs"),
        space: 10.0,
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 15.0),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 10.0,
            ),
            child: Container(
              height: 60.0,
              width: double.infinity,
              child: BlocBuilder<AppliedJobsCubit, AppliedjobsState>(
                builder: (context, state) {
                  final cubit = context.read<AppliedJobsCubit>();
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: cubit.appliedJobsStatus.length,
                      itemBuilder: (context, index) {
                        return JobStatusWidget(
                          onTap: () {
                            cubit.changeCategory(index);
                          },
                          isActive: state.category == index,
                          title: translateLang(
                            context,
                            cubit.appliedJobsStatus[index].toString(),
                          ),
                        );
                      },
                      separatorBuilder:
                          (context, index) => const SizedBox(width: 10.0),
                    ),
                  );
                },
              ),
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: BlocBuilder<AppliedJobsCubit, AppliedjobsState>(
                        builder: (context, state) {
                          if (state is GetAppliedJobsLoadingState) {
                            return Center(
                              child: CircularProgressIndicator(
                                color: AppColors.primaryColor,
                              ),
                            );
                          }
                          if (state is GetAppliedJobsFailureState) {
                            return Center(
                              child: Text(
                                state.error,
                                style: AppTextStyles.styles18w500.copyWith(
                                  color: AppColors.borderColor,
                                ),
                              ),
                            );
                          }

                          switch (state.category) {
                            case 0:
                              return _inProgressAppliedJobs(
                                state.inProgrssJobs,
                              );
                            case 1:
                              return _acceptedAppliedJobs(state.acceptedJobs);
                            case 2:
                              return _rejectedAppliedJobs(state.rejectedJobs);
                            default:
                              return Center(
                                child: CircularProgressIndicator(
                                  color: AppColors.primaryColor,
                                ),
                              );
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  _inProgressAppliedJobs(List<AppliedJob> inProgrssJobs) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20.0),
        Text(
          "${inProgrssJobs.length} ${translateLang(context, "jobs")}",
          style: AppTextStyles.styles18w700,
        ),
        const SizedBox(height: 10.0),
        Expanded(
          child:
              inProgrssJobs.isEmpty
                  ? Center(
                    child: Text(
                      translateLang(context, "no_in_progrss_jobs"),
                      style: AppTextStyles.styles18w500.copyWith(
                        color: AppColors.borderColor,
                      ),
                    ),
                  )
                  : ListView.separated(
                    physics: BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      final job = inProgrssJobs[index];
                      return JobsWidget(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            AppPagesNames.job_details,
                            arguments: job.job?.id ?? "",
                          );
                        },
                        image: job.job!.logo ?? '',
                        jobName: job.job!.jobTitle ?? '',
                        location: job.job!.location ?? '',
                        vendorName: job.job!.vendorName ?? '',
                        jobType: job.job!.jobType ?? '',
                        jobLocationType: job.job!.jobLocationType ?? '',
                      );
                    },
                    separatorBuilder:
                        (context, index) => const SizedBox(height: 10.0),
                    itemCount: inProgrssJobs.length,
                  ),
        ),
      ],
    );
  }

  _acceptedAppliedJobs(List<AppliedJob> acceptedJobs) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20.0),
        Text(
          "${acceptedJobs.length} ${translateLang(context, "jobs")}",
          style: AppTextStyles.styles18w700,
        ),
        const SizedBox(height: 10.0),

        Expanded(
          child:
              acceptedJobs.isEmpty
                  ? Center(
                    child: Text(
                      translateLang(context, "no_accepted_jobs"),
                      style: AppTextStyles.styles18w500.copyWith(
                        color: AppColors.borderColor,
                      ),
                    ),
                  )
                  : ListView.separated(
                    physics: BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      final job = acceptedJobs[index];
                      return JobsWidget(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            AppPagesNames.job_details,
                            arguments: job.job?.id ?? "",
                          );
                        },
                        image: job.job!.logo ?? '',
                        jobName: job.job!.jobTitle!,
                        location: job.job!.location!,
                        vendorName: job.job!.vendorName!,
                        jobType: job.job!.jobType!,
                        jobLocationType: job.job!.jobLocationType!,
                      );
                    },
                    separatorBuilder:
                        (context, index) => const SizedBox(height: 10.0),
                    itemCount: acceptedJobs.length,
                  ),
        ),
      ],
    );
  }

  _rejectedAppliedJobs(List<AppliedJob> rejectedJobs) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20.0),
        Text(
          "${rejectedJobs.length} ${translateLang(context, "jobs")}",
          style: AppTextStyles.styles18w700,
        ),
        const SizedBox(height: 10.0),

        Expanded(
          child:
              rejectedJobs.isEmpty
                  ? Center(
                    child: Text(
                      translateLang(context, "no_rejected_jobs"),
                      style: AppTextStyles.styles18w500.copyWith(
                        color: AppColors.borderColor,
                      ),
                    ),
                  )
                  : ListView.separated(
                    physics: BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      final job = rejectedJobs[index];
                      return JobsWidget(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            AppPagesNames.job_details,
                            arguments: job.job?.id ?? "",
                          );
                        },
                        image: job.job!.logo ?? '',
                        jobName: job.job!.jobTitle ?? "",
                        location: job.job!.location ?? "",
                        vendorName: job.job!.vendorName ?? "",
                        jobType: job.job!.jobType ?? "",
                        jobLocationType: job.job!.jobLocationType ?? "",
                      );
                    },
                    separatorBuilder:
                        (context, index) => const SizedBox(height: 10.0),
                    itemCount: rejectedJobs.length,
                  ),
        ),
      ],
    );
  }
}

class FavorietWidget extends StatelessWidget {
  final String image;
  final String field;
  final VoidCallback onPressed;
  const FavorietWidget({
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
            // SvgPicture.asset(image, height: 90.0, width: 90.0),
            const SizedBox(width: 10.0),
            Text(field, style: AppTextStyles.styles16w700),
            const Spacer(),
            SvgPicture.asset(AppImages.rightArrow),
          ],
        ),
      ),
    );
  }
}

class JobStatusWidget extends StatelessWidget {
  final void Function()? onTap;
  final bool isActive;
  final String title;

  const JobStatusWidget({
    super.key,
    this.onTap,
    required this.isActive,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        margin: const EdgeInsets.symmetric(vertical: 10.0),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primaryColor : AppColors.white,
          borderRadius: BorderRadius.circular(30.0),
        ),
        child: Text(
          title,
          style: AppTextStyles.styles16w500.copyWith(
            color: isActive ? AppColors.white : AppColors.heavyGrey,
          ),
        ),
      ),
    );
  }
}
