import 'dart:developer';
import 'dart:io';

import '../../../core/classes/failure.dart';
import '../../models/jobs/get_jobs.dart';
import '../../models/job_details_model.dart';
import '../../providers/jobs/jobs.dart';

class JobsRepository {
  JobsRepository({required this.jobsProvider});
  JobsProvider jobsProvider;

  Future<GetJobsModel> getJobs({
    required int pageNo,
    required int? perPage,
    String? jobType,
    int? stateId,
    String? jobLocationType,
  }) async {
    try {
      final result = await jobsProvider.getJobs(
        pageNo: pageNo,
        perPage: perPage,
        stateId: stateId,
        jobType: jobType,
        jobLocationType: jobLocationType,
      );
      return GetJobsModel.fromJson(result);
    } on ApiException catch (e) {
      log("==========Error=======================");
      log(e.failure.message.toString());
      throw e;
    }
  }

  Future<Map<String, dynamic>> submitJob(File resume, int jobId) async {
    try {
      final result = await jobsProvider.submitJob(resume, jobId);
      return result;
    } catch (e) {
      throw e;
    }
  }

  Future<JobDetailsResponse> getJobDetails({required int jobId}) async {
    try {
      final result = await jobsProvider.getJobDetails(jobId: jobId);
      return JobDetailsResponse.fromJson(result);
    } on ApiException catch (e) {
      log("==========Error Job Details=======================");
      log(e.failure.message.toString());
      throw e;
    }
  }
}
