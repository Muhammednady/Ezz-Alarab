// presentation/screens/Business/job/candidate_details_screen.dart
import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:ezzalarab/data/models/jobs/job_applicants.dart';
import 'package:ezzalarab/data/providers/jobs/job_application.dart';
import 'package:ezzalarab/data/repositories/jobs/job_application.dart';
import 'package:ezzalarab/logic/cubit/jobs/job_application/job_application_cubit.dart';
import 'package:ezzalarab/presentation/screens/Business/job/widget/pdf_Viewer.dart';
import 'package:ezzalarab/presentation/widgets/back_btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

class CandidateDetailsScreen extends StatefulWidget {
  final ApplicantItem applicant;

  const CandidateDetailsScreen({Key? key, required this.applicant})
    : super(key: key);

  @override
  State<CandidateDetailsScreen> createState() => _CandidateDetailsScreenState();
}

class _CandidateDetailsScreenState extends State<CandidateDetailsScreen> {
  bool isExpanded = false;

  // ✅ عرض خيارات الـ CV
  void _showCvOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder:
          (context) => Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Drag Handle
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                // Title
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    translateLang(context, 'CV_Options'),
                    style: AppTextStyles.styles18w700,
                  ),
                ),
                // Option 1: View PDF
                ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.remove_red_eye,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  title: Text(
                    translateLang(context, 'View_CV'),
                    style: AppTextStyles.styles16w600,
                  ),
                  subtitle: Text(
                    translateLang(context, 'View_CV_in_app'),
                    style: AppTextStyles.styles12w500.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    showPdfViewer(
                      context,
                      widget.applicant.cvUrl!,
                      '${widget.applicant.applicant?.name ?? "CV"}_Resume',
                    );
                  },
                ),
                // Option 2: Open in Browser
                ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.open_in_new,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  title: Text(
                    translateLang(context, 'Open_in_browser'),
                    style: AppTextStyles.styles16w600,
                  ),
                  subtitle: Text(
                    translateLang(context, 'Open_CV_externally'),
                    style: AppTextStyles.styles12w500.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                  onTap: () async {
                    Navigator.pop(context);
                    final uri = Uri.parse(widget.applicant.cvUrl!);
                    if (await canLaunchUrl(uri)) {
                      await launchUrl(
                        uri,
                        mode: LaunchMode.externalApplication,
                      );
                    } else {
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              translateLang(context, 'Could_not_open_CV'),
                            ),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    }
                  },
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
    );
  }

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

  bool _isDecisionMade() {
    final status = widget.applicant.status?.toLowerCase();
    return status == 'accepted' || status == 'rejected';
  }

  void showPdfViewer(BuildContext context, String pdfUrl, String fileName) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => PdfViewer(pdfUrl: pdfUrl, fileName: fileName),
    );
  }

  @override
  Widget build(BuildContext context) {
    final applicantUser = widget.applicant.applicant;

    return BlocProvider(
      create:
          (context) => JobApplicationCubit(
            jobApplicationRepository: JobApplicationRepository(
              jobApplicationProvider: JobApplicationProvider(),
            ),
          ),
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        appBar: AppBar(
          title: Text(
            translateLang(context, "Candidate_details"),
            style: AppTextStyles.styles18w700,
          ),
          centerTitle: true,
          backgroundColor: AppColors.backgroundColor,
          leading: const AppBackButton(space: 10.0),
        ),
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Profile Section
                    Container(
                      width: double.infinity,
                      color: Colors.white,
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          // Profile Image
                          CircleAvatar(
                            radius: 50,
                            backgroundColor: Colors.grey[300],
                            backgroundImage:
                                applicantUser?.avatar != null &&
                                        applicantUser!.avatar!.isNotEmpty
                                    ? NetworkImage(applicantUser.avatar!)
                                    : null,
                            child:
                                applicantUser?.avatar == null
                                    ? Icon(
                                      Icons.person,
                                      size: 56,
                                      color: Colors.grey[600],
                                    )
                                    : null,
                          ),

                          const SizedBox(height: 16),

                          // Name
                          Text(
                            applicantUser?.name ?? 'Unknown',
                            style: AppTextStyles.styles18w700,
                          ),

                          const SizedBox(height: 4),

                          // Email
                          Text(
                            applicantUser?.email ?? '',
                            style: AppTextStyles.styles16w400.copyWith(
                              color: Colors.grey[600],
                            ),
                          ),

                          const SizedBox(height: 12),

                          // Status Badge
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: _getStatusColor(
                                widget.applicant.status,
                              ).withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              widget.applicant.status == "In Progress"
                                  ? 'New'
                                  : "${widget.applicant.status}",
                              style: AppTextStyles.styles14w500.copyWith(
                                color: _getStatusColor(widget.applicant.status),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Details Section
                    Container(
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(24.0),
                          topRight: Radius.circular(24.0),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              translateLang(context, "Application_Details"),
                              style: AppTextStyles.styles18w700,
                            ),

                            const SizedBox(height: 20),

                            // Application ID
                            _buildInfoRow(
                              icon: Icons.badge_outlined,
                              label: translateLang(context, 'Application_ID'),
                              value: '#${widget.applicant.id}',
                            ),

                            const SizedBox(height: 16),

                            // ✅ CV Section with Options
                            if (widget.applicant.cvUrl != null &&
                                widget.applicant.cvUrl!.isNotEmpty)
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    translateLang(context, "Resume"),
                                    style: AppTextStyles.styles18w700,
                                  ),
                                  const SizedBox(height: 12),
                                  InkWell(
                                    onTap: _showCvOptions,
                                    child: Container(
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        color: AppColors.primaryColor
                                            .withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: AppColors.primaryColor
                                              .withOpacity(0.3),
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                            width: 48,
                                            height: 48,
                                            decoration: BoxDecoration(
                                              color: AppColors.primaryColor,
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: const Icon(
                                              Icons.description,
                                              color: Colors.white,
                                              size: 28,
                                            ),
                                          ),
                                          const SizedBox(width: 16),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  translateLang(
                                                    context,
                                                    'View_or_Download_CV',
                                                  ),
                                                  style:
                                                      AppTextStyles
                                                          .styles16w600,
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  translateLang(
                                                    context,
                                                    'Tap_to_see_options',
                                                  ),
                                                  style: AppTextStyles
                                                      .styles12w500
                                                      .copyWith(
                                                        color: Colors.grey[600],
                                                      ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Icon(
                                            Icons.arrow_forward_ios,
                                            size: 18,
                                            color: AppColors.primaryColor,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom Action Buttons
            BlocListener<JobApplicationCubit, JobApplicationState>(
              listener: (context, state) {
                if (state is JobApplicationAccepted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        translateLang(
                          context,
                          "Candidate_accepted_successfully",
                        ),
                      ),
                      backgroundColor: Colors.green,
                    ),
                  );
                  Navigator.pop(context, true);
                } else if (state is JobApplicationRejected) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        translateLang(
                          context,
                          "Candidate_rejected_successfully",
                        ),
                      ),
                      backgroundColor: Colors.green,
                    ),
                  );
                  Navigator.pop(context, true);
                } else if (state is JobApplicationError) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.message),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              child: BlocBuilder<JobApplicationCubit, JobApplicationState>(
                builder: (context, state) {
                  final isLoading = state is JobApplicationLoading;
                  final isDecisionMade = _isDecisionMade();

                  return Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed:
                                isDecisionMade || isLoading
                                    ? null
                                    : () {
                                      context
                                          .read<JobApplicationCubit>()
                                          .acceptApplication(
                                            applicantId:
                                                widget.applicant.id ?? 0,
                                          );
                                    },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primaryColor,
                              foregroundColor: Colors.white,
                              disabledBackgroundColor: Colors.grey[300],
                              disabledForegroundColor: Colors.grey[600],
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                              elevation: 0,
                            ),
                            child:
                                isLoading && state is! JobApplicationRejected
                                    ? const SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                              Colors.white,
                                            ),
                                      ),
                                    )
                                    : Text(
                                      translateLang(context, "Accept"),
                                      style: AppTextStyles.styles14w700
                                          .copyWith(
                                            color:
                                                isDecisionMade || isLoading
                                                    ? Colors.grey[600]
                                                    : Colors.white,
                                          ),
                                    ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: OutlinedButton(
                            onPressed:
                                isDecisionMade || isLoading
                                    ? null
                                    : () {
                                      context
                                          .read<JobApplicationCubit>()
                                          .rejectApplication(
                                            applicantId:
                                                widget.applicant.id ?? 0,
                                          );
                                    },
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.primaryColor,
                              disabledForegroundColor: Colors.grey[600],
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                              side: BorderSide(
                                color:
                                    isDecisionMade || isLoading
                                        ? Colors.grey[300]!
                                        : AppColors.primaryColor,
                              ),
                            ),
                            child:
                                isLoading && state is! JobApplicationAccepted
                                    ? SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                              AppColors.primaryColor,
                                            ),
                                      ),
                                    )
                                    : Text(
                                      translateLang(context, "Reject"),
                                      style: AppTextStyles.styles14w700
                                          .copyWith(
                                            color:
                                                isDecisionMade || isLoading
                                                    ? Colors.grey[600]
                                                    : AppColors.primaryColor,
                                          ),
                                    ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 20, color: AppColors.primaryColor),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTextStyles.styles12w500.copyWith(
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 2),
              Text(value, style: AppTextStyles.styles16w600),
            ],
          ),
        ),
      ],
    );
  }
}
