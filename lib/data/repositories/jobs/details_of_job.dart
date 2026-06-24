import 'package:ezzalarab/data/models/jobs/details_of_job.dart';
import 'package:ezzalarab/data/models/jobs/job_applicants.dart';
import 'package:ezzalarab/data/providers/jobs/details_of_job.dart';

class DetailsOfJobRepository {
  final DetailsOfJobProvider detailsOfJobProvider;

  DetailsOfJobRepository({required this.detailsOfJobProvider});

  Future<DetailsOfJobModel> getJobDetails(int jobId) async {
    try {
      final result = await detailsOfJobProvider.getJobDetails(jobId);
      return DetailsOfJobModel.fromJson(result);
    } catch (e) {
      rethrow;
    }
  }

  Future<JobApplicantsModel> getJobApplicants({
    required int jobId,
    int page = 1,
  }) async {
    try {
      final result = await detailsOfJobProvider.getJobApplicants(
        jobId: jobId,
        page: page,
      );
      return JobApplicantsModel.fromJson(result);
    } catch (e) {
      rethrow;
    }
  }

  Future<DetailsOfJobModel> closeJob(int jobId) async {
    try {
      final result = await detailsOfJobProvider.closeJob(jobId);
      return DetailsOfJobModel.fromJson(result);
    } catch (e) {
      rethrow;
    }
  }

  Future<DetailsOfJobModel> openJob(int jobId) async {
    try {
      final result = await detailsOfJobProvider.openJob(jobId);
      return DetailsOfJobModel.fromJson(result);
    } catch (e) {
      rethrow;
    }
  }

  // ✅ إضافة method التعديل
  Future<DetailsOfJobModel> updateJob({
    required int jobId,
    required Map<String, dynamic> data,
  }) async {
    try {
      final result = await detailsOfJobProvider.updateJob(
        jobId: jobId,
        data: data,
      );
      return DetailsOfJobModel.fromJson(result);
    } catch (e) {
      rethrow;
    }
  }
}
