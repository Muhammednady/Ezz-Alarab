import 'package:bloc/bloc.dart';
import 'package:ezzalarab/data/repositories/jobs/job_application.dart';
import 'package:meta/meta.dart';

part 'job_application_state.dart';

class JobApplicationCubit extends Cubit<JobApplicationState> {
  final JobApplicationRepository jobApplicationRepository;
  JobApplicationCubit({required this.jobApplicationRepository})
    : super(JobApplicationInitial());

  Future<void> acceptApplication({required int applicantId}) async {
    emit(JobApplicationLoading());
    try {
      await jobApplicationRepository.acceptApplication(
        applicantId: applicantId,
      );
      emit(JobApplicationAccepted());
    } catch (e) {
      emit(JobApplicationError(e.toString()));
    }
  }

  Future<void> rejectApplication({required int applicantId}) async {
    emit(JobApplicationLoading());
    try {
      await jobApplicationRepository.rejectApplication(
        applicantId: applicantId,
      );
      emit(JobApplicationRejected());
    } catch (e) {
      emit(JobApplicationError(e.toString()));
    }
  }
}
