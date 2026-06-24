// presentation/screens/Business/job/widget/candidates_section.dart
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/data/models/jobs/job_applicants.dart';
import 'package:flutter/material.dart';

class CandidatesSection extends StatelessWidget {
  final List<ApplicantItem> applicants; // ✅ تغيير النوع
  final String title;
  final Color? primaryColor;
  final Function(ApplicantItem)? onCandidateTap; // ✅ تغيير النوع
  final double? height;

  const CandidatesSection({
    Key? key,
    required this.applicants,
    this.title = 'Candidates',
    this.primaryColor,
    this.onCandidateTap,
    this.height = 400,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with count
          Text(
            '${applicants.length} ${translateLang(context, title)}',
            style: AppTextStyles.styles18w700.copyWith(color: Colors.grey[800]),
          ),

          const SizedBox(height: 16),

          // ✅ Empty State
          if (applicants.isEmpty)
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.people_outline,
                      size: 80,
                      color: Colors.grey.shade400,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      translateLang(context, 'No_applicants_yet'),
                      style: AppTextStyles.styles16w500.copyWith(
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            // Scrollable List
            Expanded(
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: applicants.length,
                itemBuilder: (context, index) {
                  return CandidateCard(
                    applicant: applicants[index],
                    onTap: () {
                      if (onCandidateTap != null) {
                        onCandidateTap!(applicants[index]);
                      }
                    },
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class CandidateCard extends StatelessWidget {
  final ApplicantItem applicant;
  final VoidCallback? onTap;

  const CandidateCard({Key? key, required this.applicant, this.onTap})
    : super(key: key);

  Color _getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'accepted':
        return AppColors.lightGreenColor;
      case 'rejected':
        return Colors.red;
      case 'in progress':
      default:
        return AppColors.primaryColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Profile Image
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.grey[300],
                  backgroundImage:
                      applicant.applicant?.avatar != null &&
                              applicant.applicant!.avatar!.isNotEmpty
                          ? NetworkImage(applicant.applicant!.avatar!)
                          : null,
                  child:
                      applicant.applicant?.avatar == null ||
                              applicant.applicant!.avatar!.isEmpty
                          ? Icon(
                            Icons.person,
                            size: 32,
                            color: Colors.grey[600],
                          )
                          : null,
                ),

                const SizedBox(width: 16),

                // Candidate Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        applicant.applicant?.name ?? 'Unknown',
                        style: AppTextStyles.styles16w600.copyWith(
                          color: Colors.grey[800],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        applicant.applicant?.email ?? '',
                        style: AppTextStyles.styles14w400.copyWith(
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 6),
                      // ✅ Status Badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: _getStatusColor(
                            applicant.status,
                          ).withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          applicant.status == "In Progress"
                              ? 'New'
                              : "${applicant.status}",
                          style: AppTextStyles.styles12w500.copyWith(
                            color: _getStatusColor(applicant.status),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Arrow Icon
                Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Colors.grey[400],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
