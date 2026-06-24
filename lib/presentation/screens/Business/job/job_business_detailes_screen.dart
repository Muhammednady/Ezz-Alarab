import 'package:ezzalarab/constants/app_pages_names.dart';
import 'package:ezzalarab/logic/cubit/jobs/details_of_job/details_of_job_cubit.dart';
import 'package:ezzalarab/presentation/screens/Business/job/widget/candidates_section.dart';
import 'package:ezzalarab/presentation/screens/Business/job/widget/job_detailes_section.dart';
import 'package:ezzalarab/presentation/screens/Business/job/widget/job_status_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../constants/app_colors.dart';
import '../../../../constants/text_styles.dart';
import '../../../../core/functions/translate.dart';
import '../../../widgets/back_btn.dart';
import 'package:flutter/material.dart';

class JobBusinessDetailesScreen extends StatefulWidget {
  const JobBusinessDetailesScreen({super.key, required this.jobId});
  final int jobId;

  @override
  State<JobBusinessDetailesScreen> createState() =>
      _JobBusinessDetailesScreenState();
}

class _JobBusinessDetailesScreenState extends State<JobBusinessDetailesScreen> {
  int selectedIndex = 0;
  final List<String> jobDetailesTitle = ["job_details", "candidates"];

  @override
  void initState() {
    super.initState();
    context.read<DetailsOfJobCubit>().clearCache();

    context.read<DetailsOfJobCubit>().getJobDetails(id: widget.jobId);
    context.read<DetailsOfJobCubit>().getJobApplicants(jobId: widget.jobId);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DetailsOfJobCubit, DetailsOfJobState>(
      listener: (context, state) {
        if (state is JobStatusChanged) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                translateLang(context, 'job_status_updated_successfully'),
                style: const TextStyle(color: Colors.white),
              ),
              backgroundColor: Colors.green,
              duration: const Duration(seconds: 2),
            ),
          );
        }

        if (state is JobStatusChangeFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                state.message,
                style: const TextStyle(color: Colors.white),
              ),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 3),
            ),
          );
        }
      },
      builder: (context, state) {
        if (state is DetailsOfJobLoading) {
          return Scaffold(
            backgroundColor: AppColors.backgroundColor,
            appBar: AppBar(
              title: Text(
                translateLang(context, 'Job_Details'),
                style: AppTextStyles.styles18w700,
              ),
              centerTitle: true,
              backgroundColor: AppColors.backgroundColor,
              leading: const AppBackButton(space: 10.0),
            ),
            body: Center(
              child: CircularProgressIndicator(color: AppColors.primaryColor),
            ),
          );
        }

        if (state is DetailsOfJobFailure) {
          return Scaffold(
            backgroundColor: AppColors.backgroundColor,
            appBar: AppBar(
              title: Text(
                translateLang(context, 'Job_Details'),
                style: AppTextStyles.styles18w700,
              ),
              centerTitle: true,
              backgroundColor: AppColors.backgroundColor,
              leading: const AppBackButton(space: 10.0),
            ),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    state.message,
                    style: AppTextStyles.styles16w500.copyWith(
                      color: Colors.red,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<DetailsOfJobCubit>().getJobDetails(
                        id: widget.jobId,
                      );
                    },
                    child: Text(translateLang(context, 'Retry')),
                  ),
                ],
              ),
            ),
          );
        }

        if (state is DetailsOfJobSuccess ||
            state is ApplicantsLoading ||
            state is ApplicantsSuccess ||
            state is ApplicantsFailure ||
            state is JobStatusChanging ||
            state is JobStatusChanged ||
            state is JobStatusChangeFailure) {
          final jobDetails =
              state is DetailsOfJobSuccess
                  ? state.detailsOfJobModel
                  : state is ApplicantsLoading
                  ? state.detailsOfJobModel
                  : state is ApplicantsSuccess
                  ? state.detailsOfJobModel
                  : state is ApplicantsFailure
                  ? state.detailsOfJobModel
                  : state is JobStatusChanging
                  ? state.detailsOfJobModel
                  : state is JobStatusChanged
                  ? state.detailsOfJobModel
                  : (state as JobStatusChangeFailure).detailsOfJobModel;

          final jobStatus =
              (jobDetails.job?.status_for_filter ?? '').toLowerCase();

          final bool isJobOpen = jobStatus == 'active';
          final bool isChangingStatus = state is JobStatusChanging;

          return Scaffold(
            backgroundColor: AppColors.backgroundColor,
            appBar: AppBar(
              title: Text(
                jobDetails.job?.jobTitle ?? 'Job Details',
                style: AppTextStyles.styles18w700,
              ),
              centerTitle: true,
              backgroundColor: AppColors.backgroundColor,
              leading: const AppBackButton(space: 10.0),

              actions: [
                IconButton(
                  icon: Icon(Icons.edit, color: AppColors.primaryColor),
                  onPressed: () async {
                    final result = await Navigator.pushNamed(
                      context,
                      AppPagesNames.EDIT_JOB,
                      arguments: jobDetails.job,
                    );

                    if (result == true && mounted) {
                      context.read<DetailsOfJobCubit>().getJobDetails(
                        id: widget.jobId,
                      );
                    }
                  },
                  tooltip: translateLang(context, 'edit_job'),
                ),
                const SizedBox(width: 8),
              ],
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
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                    child: Center(
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: 2,
                        itemBuilder: (context, index) {
                          return JobStatusWidget(
                            onTap: () {
                              setState(() {
                                selectedIndex = index;
                              });

                              if (index == 1) {
                                context
                                    .read<DetailsOfJobCubit>()
                                    .getJobApplicants(jobId: widget.jobId);
                              }
                            },
                            isActive: selectedIndex == index,
                            title: translateLang(
                              context,
                              jobDetailesTitle[index],
                            ),
                          );
                        },
                        separatorBuilder:
                            (context, index) => const SizedBox(width: 20.0),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 15.0),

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
                    child: Builder(
                      builder: (context) {
                        if (selectedIndex == 0) {
                          return Column(
                            children: [
                              Expanded(
                                child: JobDetailsSection(
                                  jobType: jobDetails.job?.jobType ?? "N/A",
                                  salary: jobDetails.job?.salaryRange ?? "N/A",
                                  location:
                                      jobDetails.job?.jobLocationType ?? "N/A",
                                  description:
                                      jobDetails.job?.description ?? "N/A",
                                  backgroundColor: Colors.grey[50],
                                ),
                              ),

                              Container(
                                padding: const EdgeInsets.all(20.0),
                                decoration: BoxDecoration(
                                  color: AppColors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.1),
                                      spreadRadius: 1,
                                      blurRadius: 10,
                                      offset: const Offset(0, -2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    // ❌ Close Job Button
                                    Expanded(
                                      child: ElevatedButton(
                                        onPressed:
                                            !isChangingStatus
                                                ? () {
                                                  context
                                                      .read<DetailsOfJobCubit>()
                                                      .closeJob(
                                                        jobId: widget.jobId,
                                                      );
                                                }
                                                : null,
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: const Color.fromARGB(
                                            255,
                                            124,
                                            16,
                                            8,
                                          ),
                                          foregroundColor: Colors.white,
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 16,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                          elevation: 2,
                                        ),
                                        child:
                                            isChangingStatus
                                                ? const SizedBox(
                                                  height: 20,
                                                  width: 20,
                                                  child:
                                                      CircularProgressIndicator(
                                                        color: Colors.white,
                                                        strokeWidth: 2,
                                                      ),
                                                )
                                                : Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    const Icon(
                                                      Icons.close,
                                                      size: 20,
                                                    ),
                                                    const SizedBox(width: 8),
                                                    Text(
                                                      translateLang(
                                                        context,
                                                        'close_job',
                                                      ),
                                                      style: const TextStyle(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                      ),
                                    ),

                                    const SizedBox(width: 16),

                                    // ✅ Open Job Button
                                    Expanded(
                                      child: ElevatedButton(
                                        onPressed:
                                            !isChangingStatus
                                                ? () {
                                                  context
                                                      .read<DetailsOfJobCubit>()
                                                      .openJob(
                                                        jobId: widget.jobId,
                                                      );
                                                }
                                                : null,
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor:
                                              AppColors
                                                  .primaryColor, // ✅ دايماً أخضر
                                          foregroundColor: Colors.white,
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 16,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                          elevation: 2,
                                        ),
                                        child:
                                            isChangingStatus
                                                ? const SizedBox(
                                                  height: 20,
                                                  width: 20,
                                                  child:
                                                      CircularProgressIndicator(
                                                        color: Colors.white,
                                                        strokeWidth: 2,
                                                      ),
                                                )
                                                : Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    const Icon(
                                                      Icons.lock_open_rounded,
                                                      size: 20,
                                                    ),
                                                    const SizedBox(width: 8),
                                                    Text(
                                                      translateLang(
                                                        context,
                                                        'open_job',
                                                      ),
                                                      style: const TextStyle(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        }

                        if (selectedIndex == 1) {
                          if (state is ApplicantsLoading) {
                            return Center(
                              child: CircularProgressIndicator(
                                color: AppColors.primaryColor,
                              ),
                            );
                          }

                          if (state is ApplicantsFailure) {
                            return Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    state.message,
                                    style: AppTextStyles.styles16w500.copyWith(
                                      color: Colors.red,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 16),
                                  ElevatedButton(
                                    onPressed: () {
                                      context
                                          .read<DetailsOfJobCubit>()
                                          .getJobApplicants(
                                            jobId: widget.jobId,
                                          );
                                    },
                                    child: Text(
                                      translateLang(context, 'Retry'),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }

                          if (state is ApplicantsSuccess) {
                            return CandidatesSection(
                              applicants: state.applicantsModel.items ?? [],
                              title: 'candidates',
                              height: 500,
                              onCandidateTap: (applicant) async {
                                final result = await Navigator.pushNamed(
                                  context,
                                  AppPagesNames.CANDIDATE_DETAILS,
                                  arguments: applicant,
                                );

                                if (result == true && mounted) {
                                  context
                                      .read<DetailsOfJobCubit>()
                                      .getJobApplicants(jobId: widget.jobId);
                                }
                              },
                            );
                          }

                          return Center(
                            child: Text(
                              translateLang(context, 'Loading_candidates'),
                              style: AppTextStyles.styles14w500,
                            ),
                          );
                        }

                        return const Center(child: Text("Unknown Tab"));
                      },
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
