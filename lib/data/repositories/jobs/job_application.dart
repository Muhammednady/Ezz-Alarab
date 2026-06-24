import 'package:ezzalarab/data/providers/jobs/job_application.dart';

class JobApplicationRepository {
  final JobApplicationProvider jobApplicationProvider;

  JobApplicationRepository({required this.jobApplicationProvider});
  Future<void> acceptApplication({required int applicantId}) async {
    try {
      await jobApplicationProvider.acceptApplication(applicantId: applicantId);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> rejectApplication({required int applicantId}) async {
    try {
      await jobApplicationProvider.rejectApplication(applicantId: applicantId);
    } catch (e) {
      rethrow;
    }
  }
}
