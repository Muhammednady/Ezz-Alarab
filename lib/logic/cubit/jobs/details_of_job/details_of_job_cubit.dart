import 'dart:developer';
import 'package:bloc/bloc.dart';
import 'package:ezzalarab/core/classes/failure.dart';
import 'package:ezzalarab/data/models/jobs/details_of_job.dart';
import 'package:ezzalarab/data/models/jobs/job_applicants.dart';
import 'package:ezzalarab/data/repositories/jobs/details_of_job.dart';

part 'details_of_job_state.dart';

class DetailsOfJobCubit extends Cubit<DetailsOfJobState> {
  final DetailsOfJobRepository detailsOfJobRepository;

  DetailsOfJobCubit({required this.detailsOfJobRepository})
    : super(DetailsOfJobInitial());

  DetailsOfJobModel? _currentJobDetails;

  Future<void> getJobDetails({required int id}) async {
    try {
      if (_currentJobDetails != null) {
        emit(DetailsOfJobSuccess(detailsOfJobModel: _currentJobDetails!));

        final result = await detailsOfJobRepository.getJobDetails(id);
        _currentJobDetails = result;
        emit(DetailsOfJobSuccess(detailsOfJobModel: result));
        return;
      }
      emit(DetailsOfJobLoading());

      final result = await detailsOfJobRepository.getJobDetails(id);

      log("✅ Jobs loaded: ${result} jobs");
      _currentJobDetails = result;

      emit(DetailsOfJobSuccess(detailsOfJobModel: result));
    } on ApiException catch (e) {
      log("❌ ApiException: ${e.failure.message}");
      emit(DetailsOfJobFailure(message: e.failure.message));
    } catch (e) {
      log("❌ Unknown error: $e");
      emit(DetailsOfJobFailure(message: 'Failed to load jobs'));
    }
  }

  void clearCache() {
    _currentJobDetails = null;
  }

  Future<void> getJobApplicants({required int jobId}) async {
    if (_currentJobDetails == null) {
      log("⚠️ No job details loaded yet");
      return;
    }

    try {
      emit(ApplicantsLoading(detailsOfJobModel: _currentJobDetails!));

      final result = await detailsOfJobRepository.getJobApplicants(
        jobId: jobId,
        page: 1,
      );

      log("✅ Applicants loaded: ${result.items?.length ?? 0} applicants");

      emit(
        ApplicantsSuccess(
          detailsOfJobModel: _currentJobDetails!,
          applicantsModel: result,
        ),
      );
    } on ApiException catch (e) {
      log("❌ ApiException: ${e.failure.message}");
      emit(
        ApplicantsFailure(
          detailsOfJobModel: _currentJobDetails!,
          message: e.failure.message,
        ),
      );
    } catch (e) {
      log("❌ Unknown error: $e");
      emit(
        ApplicantsFailure(
          detailsOfJobModel: _currentJobDetails!,
          message: 'Failed to load applicants',
        ),
      );
    }
  }

  // ✅ تحديث closeJob - مع تحديث البيانات المحلية
  Future<void> closeJob({required int jobId}) async {
    if (_currentJobDetails == null) {
      log("⚠️ No job details loaded yet");
      return;
    }

    try {
      emit(JobStatusChanging(detailsOfJobModel: _currentJobDetails!));

      final result = await detailsOfJobRepository.closeJob(jobId);

      log("✅ Job closed successfully");
      _currentJobDetails = result;

      emit(JobStatusChanged(detailsOfJobModel: _currentJobDetails!));
    } on ApiException catch (e) {
      log("❌ ApiException: ${e.failure.message}");
      emit(
        JobStatusChangeFailure(
          detailsOfJobModel: _currentJobDetails!,
          message: e.failure.message,
        ),
      );
    } catch (e) {
      log("❌ Unknown error: $e");
      emit(
        JobStatusChangeFailure(
          detailsOfJobModel: _currentJobDetails!,
          message: 'Failed to close job',
        ),
      );
    }
  }

  // ✅ تحديث openJob - مع تحديث البيانات المحلية
  Future<void> openJob({required int jobId}) async {
    if (_currentJobDetails == null) {
      log("⚠️ No job details loaded yet");
      return;
    }

    try {
      emit(JobStatusChanging(detailsOfJobModel: _currentJobDetails!));

      final result = await detailsOfJobRepository.openJob(jobId);

      log("✅ Job opened successfully");
      _currentJobDetails = result;

      emit(JobStatusChanged(detailsOfJobModel: _currentJobDetails!));
    } on ApiException catch (e) {
      log("❌ ApiException: ${e.failure.message}");
      emit(
        JobStatusChangeFailure(
          detailsOfJobModel: _currentJobDetails!,
          message: e.failure.message,
        ),
      );
    } catch (e) {
      log("❌ Unknown error: $e");
      emit(
        JobStatusChangeFailure(
          detailsOfJobModel: _currentJobDetails!,
          message: 'Failed to open job',
        ),
      );
    }
  }

  Future<void> updateJob({
    required int jobId,
    required String jobTitle,
    required String jobType,
    required String jobLocationType,
    required String salaryRange,
    required String description,
  }) async {
    try {
      emit(JobUpdating());

      final data = {
        'job_title': jobTitle,
        'job_type': jobType,
        'job_location_type': jobLocationType,
        'salary_range': salaryRange,
        'description': description,
      };

      final result = await detailsOfJobRepository.updateJob(
        jobId: jobId,
        data: data,
      );

      log("✅ Job updated successfully");
      _currentJobDetails = result;

      emit(JobUpdated(detailsOfJobModel: result));
    } on ApiException catch (e) {
      log("❌ ApiException: ${e.failure.message}");
      emit(JobUpdateFailure(message: e.failure.message));
    } catch (e) {
      log("❌ Unknown error: $e");
      emit(JobUpdateFailure(message: 'Failed to update job'));
    }
  }
}
