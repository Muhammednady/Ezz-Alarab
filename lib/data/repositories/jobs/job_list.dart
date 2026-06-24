import 'package:ezzalarab/data/models/jobs/JobListModel.dart';
import 'package:ezzalarab/data/providers/jobs/job_list.dart';

class JobsListRepository {
  final JobsListProvider jobsListProvider;

  JobsListRepository({required this.jobsListProvider});

  Future<JobListModel> getJobs({
    String? status,
    int page = 1,
    int perPage = 5,
    bool skipCache = false,
  }) async {
    try {
      final result = await jobsListProvider.getJobs(
        status: status,
        page: page,
        perPage: perPage,
        skipCache: skipCache,
      );

      return JobListModel.fromJson(result);
    } catch (e) {
      rethrow;
    }
  }
}
