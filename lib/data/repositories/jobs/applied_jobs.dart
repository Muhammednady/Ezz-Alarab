import '../../models/jobs/applied_jobs.dart';
import '../../providers/jobs/applied_jobs.dart';

class AppliedJobsRepository {
  AppliedJobsRepository({required this.appliedJobsProvider});
  AppliedJobsProvider appliedJobsProvider;

  Future<AppliedJobsModel> getAppliedJobs() async {
    try {
      final result = await appliedJobsProvider.getAppliedJobs();
      return AppliedJobsModel.fromJson(result);
    } catch (e) {
      throw e;
    }
  }
}
