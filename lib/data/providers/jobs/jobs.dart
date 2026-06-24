import 'dart:io';

import 'package:dio/dio.dart';
import '../../../constants/app_urls.dart';
import '../../../core/classes/dio_helper.dart';
import '../../../core/classes/failure.dart';
import 'package:rename/platform_file_editors/abs_platform_file_editor.dart';

class JobsProvider {
  JobsProvider();

  Future<Map<String, dynamic>> getJobs({
    required int pageNo,
    required int? perPage,
    String? jobType,
    int? stateId,
    String? jobLocationType,
  }) async {
    try {
      Map<String, dynamic> queryParameters = {
        "page": pageNo,
        "per_page": perPage,
      };
      if (jobType != null) {
        queryParameters["job_type"] = jobType;
      }
      if (stateId != null) {
        queryParameters["state_id"] = stateId;
      }
      if (jobLocationType != null) {
        queryParameters["job_location_type"] = jobLocationType;
      }

      final Response response = await DioHelper.dio.get(
        AppLinks.jobs,
        queryParameters: queryParameters,
      );
      logger.e("================Jobs==============");
      logger.e(response.data);

      return response.data;
    } catch (e) {
      logger.e("================Error==============");
      logger.e(e);
      if (e is DioException) {
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }

  Future<Map<String, dynamic>> submitJob(File resume, int jobId) async {
    try {
      final formData = FormData();
      if (!await resume.exists()) {
        throw ApiException(
          failure: Failure(message: 'Resume uploaded Corrupted'),
        );
      }
      formData.files.add(
        MapEntry(
          "cv",
          await MultipartFile.fromFile(
            resume.path,
            filename: resume.path.split("/").last,
          ),
        ),
      );
      final result = await DioHelper.dio.post(
        "${AppLinks.applyJob}/$jobId",
        data: formData,
      );
      return result.data;
    } catch (e) {
      logger.e("================Error==============");
      logger.e(e);
      if (e is DioException) {
        logger.e(e.response!.data);
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }

  Future<Map<String, dynamic>> getJobDetails({required int jobId}) async {
    try {
      final Response response = await DioHelper.dio.get(
        AppLinks.jobDetails(jobId),
      );

      logger.e("================Job Details==============");
      logger.e(response.data);

      return response.data;
    } catch (e) {
      logger.e("================Error Job Details==============");
      logger.e(e);
      if (e is DioException) {
        logger.e(e.response?.data);
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }
}
