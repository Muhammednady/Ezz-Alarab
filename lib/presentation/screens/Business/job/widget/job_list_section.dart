// presentation/screens/Business/job/widget/job_list_section.dart
import 'package:ezzalarab/presentation/screens/Business/job/widget/job_widget.dart';
import 'package:flutter/material.dart';
import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/app_pages_names.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:ezzalarab/data/models/jobs/JobListModel.dart';
import 'package:ezzalarab/logic/cubit/jobs/job_list.dart/jobs_list_cubit.dart';

class JobsListSection extends StatelessWidget {
  final List<JobItem> jobs;
  final bool hasMorePages;
  final bool isLoadingMore;
  final int selectedIndex;
  final ScrollController scrollController;
  final JobsListCubit? jobsListCubit;
  final String Function(int) getEmptyMessage;

  const JobsListSection({
    Key? key,
    required this.jobs,
    required this.hasMorePages,
    required this.isLoadingMore,
    required this.selectedIndex,
    required this.scrollController,
    required this.jobsListCubit,
    required this.getEmptyMessage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (jobs.isEmpty) {
      return Expanded(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.work_outline, size: 80, color: AppColors.borderColor),
              const SizedBox(height: 16),
              Text(
                translateLang(context, getEmptyMessage(selectedIndex)),
                style: AppTextStyles.styles18w500.copyWith(
                  color: AppColors.borderColor,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () {
                  jobsListCubit?.refresh();
                },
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
                icon: const Icon(Icons.refresh, color: Colors.white),
                label: Text(
                  translateLang(context, 'Refresh'),
                  style: AppTextStyles.styles14w500.copyWith(
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    // ✅ Jobs List
    return Expanded(
      child: RefreshIndicator(
        onRefresh: () async {
          jobsListCubit?.refresh();

          await Future.delayed(const Duration(seconds: 1));
        },
        color: AppColors.primaryColor,
        child: ListView.builder(
          controller: scrollController,
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          padding: const EdgeInsets.only(bottom: 10),
          itemCount:
              hasMorePages || isLoadingMore ? jobs.length + 1 : jobs.length,
          itemBuilder: (context, index) {
            // ✅ Loading Indicator في آخر القائمة
            if (index >= jobs.length) {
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
                  AppPagesNames.DETAILS_BUSINESS,
                  arguments: job.id,
                );
              },
              image: job.logo ?? '',
              jobName: job.jobTitle ?? '',
              location: job.stateName ?? '',
              vendorName: job.vendorName ?? '',
              jobType: job.jobType ?? '',
              jobLocationType: job.jobLocationType ?? '',
            );
          },
        ),
      ),
    );
  }
}
