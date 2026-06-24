// presentation/screens/Business/job/job_business_screen.dart
import 'dart:async';
import 'dart:developer';

import 'package:ezzalarab/data/models/jobs/JobListModel.dart';
import 'package:ezzalarab/logic/cubit/business_profile/business_change_notifier.dart';
import 'package:ezzalarab/logic/cubit/jobs/job_list.dart/jobs_list_cubit.dart';
import 'package:ezzalarab/presentation/screens/Business/job/widget/addjob_button.dart';
import 'package:ezzalarab/presentation/screens/Business/job/widget/job_list_section.dart';
import 'package:ezzalarab/presentation/screens/Business/job/widget/job_statue_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/core/functions/translate.dart';

class JobBusinessScreen extends StatefulWidget {
  const JobBusinessScreen({super.key});

  @override
  State<JobBusinessScreen> createState() => _JobBusinessScreenState();
}

class _JobBusinessScreenState extends State<JobBusinessScreen> {
  final List<String> jobsStatus = ["all", "accepted", "closed"];
  int selectedIndex = 0;

  final ScrollController _scrollController = ScrollController();
  StreamSubscription<int>? _businessChangeSubscription;

  JobsListCubit? _jobsListCubit;
  bool _hasTriedAutoRefresh = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _jobsListCubit = context.read<JobsListCubit>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _jobsListCubit?.getJobs(filter: 'all', skipCache: true);
    });

    _listenToBusinessChanges();
  }

  void _listenToBusinessChanges() {
    _businessChangeSubscription = BusinessChangeNotifier().businessChangeStream
        .listen((businessId) {
          log(
            "🔔 Business change detected in Jobs Screen! New ID: $businessId",
          );

          _hasTriedAutoRefresh = false;

          context.read<JobsListCubit>().refresh();

          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  translateLang(context, 'Jobs_refreshed_for_new_business'),
                ),
                duration: const Duration(seconds: 2),
                backgroundColor: AppColors.primaryColor,
              ),
            );
          }
        });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _businessChangeSubscription?.cancel();
    super.dispose();
  }

  void _onScroll() {
    if (_jobsListCubit == null) return;

    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 100) {
      _jobsListCubit!.loadMoreJobs();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: Text(
          translateLang(context, "jobs"),
          style: AppTextStyles.styles18w700,
        ),
        centerTitle: true,
        backgroundColor: AppColors.backgroundColor,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 15.0),

          // Filter Tabs
          JobsStatusBar(
            jobsStatus: jobsStatus,
            selectedIndex: selectedIndex,
            onSelected: (index) {
              setState(() {
                selectedIndex = index;
                _hasTriedAutoRefresh = false;
              });
            },
            onFilterChange: (filter) {
              log("🔑 Filter changed to: $filter");
              // ✅ استخدام الفلتر الصحيح بدلاً من "closed" الثابت
              _jobsListCubit?.changeFilter(filter);
            },
          ),
          const SizedBox(height: 15.0),

          // Jobs List Container
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: const BorderRadius.only(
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
                    // Jobs List
                    Expanded(
                      child: BlocConsumer<JobsListCubit, JobsListState>(
                        listener: (context, state) {
                          if (state is JobsListSuccess &&
                              state.filteredJobs.isEmpty &&
                              !_hasTriedAutoRefresh) {
                            _hasTriedAutoRefresh = true;
                            log("⚠️ No jobs found. Trying auto refresh...");

                            Future.delayed(
                              const Duration(milliseconds: 500),
                              () {
                                if (mounted) {
                                  _jobsListCubit?.refresh();
                                }
                              },
                            );
                          }
                        },
                        builder: (context, state) {
                          // ⏳ Loading State
                          if (state is JobsListLoading) {
                            return Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CircularProgressIndicator(
                                    color: AppColors.primaryColor,
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    translateLang(context, 'Loading_jobs'),
                                    style: AppTextStyles.styles14w500.copyWith(
                                      color: AppColors.heavyGrey,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }

                          // ❌ Failure State
                          if (state is JobsListFailure) {
                            return Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.error_outline,
                                    size: 80,
                                    color: Colors.red.shade300,
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    state.message,
                                    style: AppTextStyles.styles16w500.copyWith(
                                      color: Colors.red,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 24),
                                  ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.primaryColor,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 24,
                                        vertical: 12,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    onPressed: () {
                                      _hasTriedAutoRefresh = false;
                                      _jobsListCubit?.refresh();
                                    },
                                    icon: const Icon(
                                      Icons.refresh,
                                      color: Colors.white,
                                    ),
                                    label: Text(
                                      translateLang(context, 'retry'),
                                      style: AppTextStyles.styles14w500
                                          .copyWith(color: AppColors.white),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }

                          // ✅ Success State or LoadingMore
                          if (state is JobsListSuccess ||
                              state is JobsListLoadingMore) {
                            List<JobItem> jobs = [];
                            int? total;
                            bool isLoadingMore = false;
                            bool hasMorePages = false;

                            if (state is JobsListSuccess) {
                              jobs = state.filteredJobs;
                              hasMorePages = state.hasMorePages;
                              total =
                                  state.jobListModel.meta?.pagination?.total;
                            } else if (state is JobsListLoadingMore) {
                              jobs = state.currentJobs;
                              isLoadingMore = true;
                            }

                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 20.0),
                                Text(
                                  "${total ?? jobs.length} ${translateLang(context, "jobs")}",
                                  style: AppTextStyles.styles18w700,
                                ),
                                const SizedBox(height: 10.0),
                                JobsListSection(
                                  jobs: jobs,
                                  hasMorePages: hasMorePages,
                                  isLoadingMore: isLoadingMore,
                                  selectedIndex: selectedIndex,
                                  scrollController: _scrollController,
                                  jobsListCubit: _jobsListCubit,
                                  getEmptyMessage: _getEmptyMessage,
                                ),
                              ],
                            );
                          }

                          return const SizedBox.shrink();
                        },
                      ),
                    ),

                    // Add New Job Button
                    AddJobButton(
                      onJobAdded: () {
                        _hasTriedAutoRefresh = false;
                        _jobsListCubit?.refresh();
                      },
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

  String _getEmptyMessage(int index) {
    switch (index) {
      case 0:
        return 'no_jobs';
      case 1:
        return 'no_accepted_jobs';
      case 2:
        return 'no_closed_jobs';
      default:
        return 'no_jobs';
    }
  }
}
