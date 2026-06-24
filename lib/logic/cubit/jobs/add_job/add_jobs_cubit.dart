// cubit/add_job/add_job_cubit.dart
import 'dart:developer';
import 'package:bloc/bloc.dart';
import 'package:ezzalarab/data/models/jobs/new_job.dart';
import 'package:ezzalarab/data/repositories/jobs/add_job.dart';
import '../../../../core/classes/failure.dart';

part 'add_jobs_state.dart';

class AddJobCubit extends Cubit<AddJobState> {
  final AddJobRepository addJobRepository;

  AddJobCubit({required this.addJobRepository}) : super(AddJobInitial());

  Future<void> addJob({
    required String jobTitle,
    required String jobType,
    required String jobLocationType,
    required String salaryRange,
    required String description,
  }) async {
    if (jobTitle.isEmpty) {
      emit(AddJobFailure(message: 'Job title is required'));
      return;
    }
    if (description.isEmpty) {
      emit(AddJobFailure(message: 'Description is required'));
      return;
    }

    emit(AddJobLoading());

    try {
      final data = {
        'job_title': jobTitle,
        'job_type': jobType,
        'job_location_type': jobLocationType,
        'salary_range': salaryRange,
        'description': description,
      };

      log("Sending job data: $data");

      // ✅ استدعاء الدالة من الـ instance (مش static)
      final result = await addJobRepository.addJob(data: data);

      log("Job added successfully: ${result.toJson()}");

      emit(AddJobSuccess(job: result));
    } on ApiException catch (e) {
      log("ApiException: ${e.failure.message}");
      emit(AddJobFailure(message: e.failure.message));
    } catch (e) {
      log("Unknown error: $e");
      emit(AddJobFailure(message: 'Failed to add job. Please try again.'));
    }
  }

  void resetState() {
    emit(AddJobInitial());
  }
}
