import 'package:ezzalarab/presentation/widgets/custom_appbar.dart';
import '../../../../constants/app_colors.dart';
import '../../../../constants/app_images_path.dart';
import '../../../../constants/app_pages_names.dart';
import '../../../../constants/text_styles.dart';
import '../../../../core/functions/translate.dart';
import '../../../../logic/cubit/home_pages/jobs/jobs_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import '../../Business/job/widget/job_widget.dart';

class AllJobsScreen extends StatefulWidget {
  const AllJobsScreen({super.key});

  @override
  State<AllJobsScreen> createState() => _AllJobsScreenState();
}

class _AllJobsScreenState extends State<AllJobsScreen> {
  final ScrollController _scrollController = ScrollController();
  int pageNo = 1;

  @override
  void initState() {
    super.initState();
    // Load initial jobs
    context.read<JobsCubit>().getJobs(pageNo: 1, perPage: 10);
    _setupScrollListener();
  }

  void _setupScrollListener() {
    _scrollController.addListener(() {
      // When user scrolls near the bottom, load more jobs
      if (_scrollController.offset >=
          _scrollController.position.maxScrollExtent - 200) {
        if (pageNo < context.read<JobsCubit>().lastpage) {
          context.read<JobsCubit>().getMoreJobs(pageNo: ++pageNo, perPage: 10);
        }
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: FixedLeadingAppBar(),
      body: BlocBuilder<JobsCubit, JobsState>(
        builder: (context, state) {
          if (state is GetJobsLoadingState && state.isGettingAll) {
            return Center(
              child: CircularProgressIndicator(color: AppColors.primaryColor),
            );
          }

          if (state is GetJobsFailureState) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: AppColors.redColor,
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32.0),
                    child: Text(
                      state.error.toLowerCase() == 'unauthenticated.'
                          ? translateLang(context, "no_jobs_available")
                          : state.error,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.styles16w500.copyWith(
                        color: AppColors.heavyGrey,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () {
                      pageNo = 1;
                      context.read<JobsCubit>().getJobs(pageNo: 1, perPage: 10);
                    },
                    icon: Icon(Icons.refresh),
                    label: Text(translateLang(context, "try_again")),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                      foregroundColor: AppColors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }

          // Access jobs from the cubit directly to ensure we have the list even during loading more state
          final jobs = context.read<JobsCubit>().jobs;

          return Column(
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
                          translateLang(context, "all_jobs"),
                          style: AppTextStyles.styles18w700.copyWith(
                            fontFamily: AppTextStyles.ibmArabic,
                          ),
                        ),
                        // const Spacer(),
                        // IconButton(
                        //   icon: Icon(
                        //     Icons.refresh,
                        //     color: AppColors.primaryColor,
                        //   ),
                        //   onPressed: () {
                        //     pageNo = 1;
                        //     context.read<JobsCubit>().getJobs(
                        //       pageNo: 1,
                        //       perPage: 10,
                        //     );
                        //   },
                        // ),
                      ],
                    ),
                    const SizedBox(height: 10.0),
                    Text(
                      translateLang(context, "browse_all_available_jobs"),
                      style: AppTextStyles.styles16w400.copyWith(
                        color: AppColors.hintColor,
                      ),
                    ),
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
                    border: Border.all(
                      color: AppColors.borderColor,
                      width: 1.0,
                    ),
                  ),
                  child:
                      jobs.isEmpty && (state is! GetJobsLoadingState)
                          ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(
                                  AppImages.briefCase,
                                  height: 80,
                                  width: 80,
                                  colorFilter: ColorFilter.mode(
                                    AppColors.lightGrey,
                                    BlendMode.srcIn,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  translateLang(context, "no_jobs_available"),
                                  style: AppTextStyles.styles18w500.copyWith(
                                    color: AppColors.lightGrey,
                                  ),
                                ),
                              ],
                            ),
                          )
                          : RefreshIndicator(
                            onRefresh: () async {
                              pageNo = 1;
                              context.read<JobsCubit>().getJobs(
                                pageNo: 1,
                                perPage: 10,
                              );
                            },
                            color: AppColors.primaryColor,
                            child: ListView.builder(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15.0,
                                vertical: 10.0,
                              ),
                              controller: _scrollController,
                              physics: AlwaysScrollableScrollPhysics(),
                              itemCount:
                                  pageNo < context.read<JobsCubit>().lastpage
                                      ? jobs.length + 1
                                      : jobs.length,
                              itemBuilder: (context, index) {
                                // Show loading indicator at the bottom
                                if (index == jobs.length) {
                                  return Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Center(
                                      child: CircularProgressIndicator(
                                        color: AppColors.primaryColor,
                                      ),
                                    ),
                                  );
                                }

                                final job = jobs[index];
                                return JobsWidget(
                                  onPressed: () {
                                    Navigator.pushNamed(
                                      context,
                                      AppPagesNames.job_details,
                                      arguments: job.id,
                                    );
                                  },
                                  key: ValueKey(job.id),
                                  image: job.logo ?? '',
                                  jobName: job.jobTitle ?? '',
                                  location: job.location ?? '',
                                  vendorName: job.vendorName ?? '',
                                  jobType: job.jobType ?? '',
                                  jobLocationType: job.jobLocationType ?? '',
                                );
                              },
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
}
