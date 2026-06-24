import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/enums.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/core/functions/show_toast.dart';
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:ezzalarab/data/models/jobs/details_of_job.dart';
import 'package:ezzalarab/data/providers/jobs/add_job.dart';
import 'package:ezzalarab/data/providers/jobs/details_of_job.dart';
import 'package:ezzalarab/data/repositories/jobs/add_job.dart';
import 'package:ezzalarab/data/repositories/jobs/details_of_job.dart';
import 'package:ezzalarab/logic/cubit/jobs/add_job/add_jobs_cubit.dart';
import 'package:ezzalarab/logic/cubit/jobs/details_of_job/details_of_job_cubit.dart';
import 'package:ezzalarab/presentation/widgets/back_btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';

class EditJobScreen extends StatefulWidget {
  const EditJobScreen({Key? key}) : super(key: key);

  @override
  State<EditJobScreen> createState() => _EditJobScreenState();
}

class _EditJobScreenState extends State<EditJobScreen> {
  final TextEditingController _jobTitleController = TextEditingController();
  final TextEditingController _salaryController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  late int jobId;

  JobType _selectedJobType = JobType.fullTime;
  JobLocationType _selectedLocation = JobLocationType.onsite;

  @override
  void dispose() {
    _jobTitleController.dispose();
    _salaryController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)!.settings.arguments as JobDetails;
    _jobTitleController.text = args.jobTitle ?? '';
    _salaryController.text = args.salaryRange ?? '';
    _descriptionController.text = args.description ?? '';
    jobId = args.id ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (context) => DetailsOfJobCubit(
            detailsOfJobRepository: DetailsOfJobRepository(
              detailsOfJobProvider: DetailsOfJobProvider(),
            ),
          ),
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7FA),
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: AppColors.backgroundColor,
          leading: const AppBackButton(space: 10.0),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  translateLang(context, "edit_job"),
                  style: AppTextStyles.styles18w700,
                ),
              ),

              // Subtitle
              const SizedBox(height: 24),

              // Job Basics Card
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16.0),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        translateLang(context, "Job_Basics"),
                        style: AppTextStyles.styles18w700,
                      ),
                      const SizedBox(height: 24),

                      // Job Title
                      _buildInputField(
                        label: translateLang(context, "Job_Title"),
                        controller: _jobTitleController,
                        hintText: translateLang(context, "Enter_Job_Title"),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return translateLang(context, 'field_required');
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),

                      // Job Type
                      _buildDropdownField(
                        label: translateLang(context, "Job_Type"),
                        value: _selectedJobType.key,
                        items: {
                          for (var type in JobType.values)
                            type.key: type.getDisplayName(context),
                        },
                        onChanged: (value) {
                          setState(() {
                            _selectedJobType = JobType.fromKey(value!);
                            print("Selected job type: $_selectedJobType");
                          });
                        },
                      ),
                      const SizedBox(height: 20),

                      // Salary Range
                      _buildInputField(
                        label: translateLang(context, 'Salary_Range'),
                        controller: _salaryController,
                        hintText: translateLang(context, 'Enter_Salary_Range'),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return translateLang(context, 'field_required');
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),

                      // Location
                      _buildDropdownField(
                        label: translateLang(context, "Location"),
                        value: _selectedLocation.key,
                        items: {
                          for (var location in JobLocationType.values)
                            location.key: location.getDisplayName(context),
                        },
                        onChanged: (value) {
                          setState(() {
                            _selectedLocation = JobLocationType.fromKey(value!);
                            String select = _selectedLocation.key;
                            print("Selected location: $select");
                          });
                        },
                      ),
                      const SizedBox(height: 20),

                      // Description
                      _buildTextAreaField(
                        label: translateLang(context, 'Description'),
                        controller: _descriptionController,
                        hintText: translateLang(context, 'Enter_Description'),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return translateLang(context, 'field_required');
                          }
                          if (value.trim().length < 10) {
                            return translateLang(
                              context,
                              'description_too_short',
                            );
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Confirm Button - Fixed
              BlocConsumer<DetailsOfJobCubit, DetailsOfJobState>(
                listener: (context, state) {
                  if (state is JobUpdated) {
                    showToast(
                      context,
                      title: translateLang(context, "success"),
                      desc: translateLang(context, "job_updated_successfully"),
                      type: ToastificationType.success,
                    );
                    Navigator.pop(context, true);
                  }
                  if (state is JobUpdateFailure) {
                    showToast(
                      context,
                      title: translateLang(context, "error"),
                      desc: state.message,
                      type: ToastificationType.error,
                    );
                  }
                },
                builder: (context, state) {
                  final isLoading = state is JobUpdating;

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            context.read<DetailsOfJobCubit>().updateJob(
                              jobTitle: _jobTitleController.text.trim(),
                              jobType: _selectedJobType.key,
                              jobLocationType: _selectedLocation.key,
                              salaryRange: _salaryController.text.trim(),
                              description: _descriptionController.text.trim(),
                              jobId: jobId,
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryColor,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(28),
                          ),
                          disabledBackgroundColor: AppColors.primaryColor
                              .withOpacity(0.6),
                        ),
                        child:
                            isLoading
                                ? const SizedBox(
                                  height: 24,
                                  width: 24,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white,
                                    ),
                                  ),
                                )
                                : Text(
                                  translateLang(context, "Confirm"),
                                  style: AppTextStyles.styles16w600.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    required String hintText,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.styles14w700),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          validator: validator,
          textInputAction: TextInputAction.done,
          style: AppTextStyles.styles14w500Label,
          decoration: InputDecoration(
            filled: true,
            hintText: hintText,
            hintStyle: AppTextStyles.styles14w500.copyWith(
              color: Colors.grey.shade400,
            ),
            fillColor: const Color(0xFFF8F9FA),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide(color: AppColors.heavyGrey, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide(color: AppColors.primaryColor, width: 1),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: const BorderSide(color: Colors.red, width: 1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: const BorderSide(color: Colors.red, width: 1),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String? value,
    required Map<String, String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.styles14w700),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: value,
          onChanged: onChanged,
          style: AppTextStyles.styles14w500,
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xFFF8F9FA),
            border: OutlineInputBorder(
              borderRadius: const BorderRadius.all(Radius.circular(25)),
              borderSide: BorderSide(color: AppColors.heavyGrey, width: 1),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: const BorderRadius.all(Radius.circular(25)),
              borderSide: BorderSide(color: AppColors.heavyGrey, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: const BorderRadius.all(Radius.circular(25)),
              borderSide: BorderSide(color: AppColors.primaryColor, width: 1),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
          ),
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
          items:
              items.entries
                  .map(
                    (entry) => DropdownMenuItem<String>(
                      value: entry.key, // القيمة المخزنة
                      child: Text(entry.value), // النص المعروض
                    ),
                  )
                  .toList(),
        ),
      ],
    );
  }

  Widget _buildTextAreaField({
    required String label,
    required TextEditingController controller,
    required String hintText,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.styles14w700),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          validator: validator,
          maxLines: 6,
          textInputAction: TextInputAction.done,
          style: AppTextStyles.styles14w500Label,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: AppTextStyles.styles14w500.copyWith(
              color: Colors.grey.shade400,
            ),
            filled: true,
            fillColor: const Color(0xFFF8F9FA),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide(color: AppColors.heavyGrey, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide(color: AppColors.primaryColor, width: 1),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: const BorderSide(color: Colors.red, width: 1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: const BorderSide(color: Colors.red, width: 1),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
          ),
        ),
      ],
    );
  }
}
