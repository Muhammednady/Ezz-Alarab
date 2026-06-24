import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:ezzalarab/presentation/screens/Business/job/widget/job_status_widget.dart';
import 'package:flutter/material.dart';

class JobsStatusBar extends StatelessWidget {
  final List<String> jobsStatus;
  final int selectedIndex;
  final Function(int index) onSelected;
  final Function(String filter) onFilterChange;

  const JobsStatusBar({
    Key? key,
    required this.jobsStatus,
    required this.selectedIndex,
    required this.onSelected,
    required this.onFilterChange,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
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
            itemCount: jobsStatus.length,
            itemBuilder: (context, index) {
              return JobStatusWidget(
                onTap: () {
                  onSelected(index);
                  onFilterChange(jobsStatus[index]);
                },
                isActive: selectedIndex == index,
                title: translateLang(context, jobsStatus[index]),
              );
            },
            separatorBuilder: (context, index) => const SizedBox(width: 10.0),
          ),
        ),
      ),
    );
  }
}
