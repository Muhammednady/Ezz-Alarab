// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:developer';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:ezzalarab/constants/app_images_path.dart';
import 'package:ezzalarab/core/classes/failure.dart';
import 'package:ezzalarab/core/functions/pick_file.dart';
import 'package:ezzalarab/data/models/local_details_actions.dart';
import 'package:ezzalarab/data/models/jobs/get_jobs.dart';
import 'package:ezzalarab/data/models/job_details_model.dart';
import 'package:ezzalarab/data/repositories/jobs/jobs.dart';
part 'jobs_state.dart';

class JobsCubit extends Cubit<JobsState> {
  JobsRepository jobsRepository;
  JobsCubit({required this.jobsRepository})
    : super(JobsState(descLinesNumber: 2, file: null));

  int lastpage = 3;

  // Store the current job details to use when updating
  JobDetails? _currentJobDetails;

  void getJobs({
    required int pageNo,
    required int? perPage,
    String? jobType,
    int? stateId,
    String? jobLocationType,
  }) async {
    log("========================_getMoreJobs====111111====");
    try {
      emit(
        GetJobsLoadingState(
          descLinesNumber: state.descLinesNumber,
          file: state.file,
          isGettingAll: true,
        ),
      );
      final result = await jobsRepository.getJobs(
        pageNo: pageNo,
        perPage: perPage,
        jobLocationType: jobLocationType,
        jobType: jobType,
        stateId: stateId,
      );
      lastpage = result.meta!.pagination!.totalPages!;
      jobs.clear();
      jobs.addAll(result.items!);
      emit(
        GetJobsSuccessState(
          jobs: result.items ?? [],
          descLinesNumber: state.descLinesNumber,
          file: state.file,
          isGettingAll: false,
        ),
      );
    } on ApiException catch (e) {
      emit(
        GetJobsFailureState(
          error: e.failure.message,
          descLinesNumber: state.descLinesNumber,
          file: state.file,
        ),
      );
    }
  }

  List<Job> jobs = List<Job>.empty(growable: true);

  void searchJobs(String search) {
    List<Job> searchJobs =
        jobs
            .where(
              (value) => value.jobTitle!.toLowerCase().contains(search.trim()),
            )
            .toList();

    emit(
      GetJobsSuccessState(
        jobs: searchJobs,
        isGettingAll: false,
        descLinesNumber: state.descLinesNumber,
        file: state.file,
      ),
    );
  }

  getMoreJobs({
    required int pageNo,
    required int perPage,
    String? jobType,
    int? stateId,
    String? jobLocationType,
  }) async {
    log(state.runtimeType.toString());
    final moreJobs = await jobsRepository.getJobs(
      pageNo: pageNo,
      perPage: perPage,
      stateId: stateId,
      jobLocationType: jobLocationType,
      jobType: jobType,
    );
    log("get morrrrrrrrrreeeeeeeeeeeee Jobs");
    log(moreJobs.items.toString());
    if (state is GetJobsSuccessState) {
      List<Job> jobs = (state as GetJobsSuccessState).jobs;
      jobs.addAll(moreJobs.items ?? []);
    }

    emit(
      GetJobsSuccessState(
        isGettingAll: pageNo == lastpage,
        jobs: jobs,
        descLinesNumber: state.descLinesNumber,
        file: state.file,
      ),
    );
  }

  final localActions = [
    LocalDetailsActions(
      icon: AppImages.www,
      title: "website",
      onPressed: () {},
    ),
    LocalDetailsActions(
      icon: AppImages.messaging,
      title: "messages",
      onPressed: () {},
    ),
    LocalDetailsActions(icon: AppImages.phone, title: "call", onPressed: () {}),
    LocalDetailsActions(
      icon: AppImages.blueLocation,
      title: "direction",
      onPressed: () {},
    ),
    LocalDetailsActions(
      icon: AppImages.share,
      title: "share",
      onPressed: () {},
    ),
  ];

  void changeDescLinesNumber() {
    // Check if we have job details
    if (state is GetJobDetailsSuccessState) {
      final currentState = state as GetJobDetailsSuccessState;
      emit(
        GetJobDetailsSuccessState(
          jobDetails: currentState.jobDetails,
          descLinesNumber: state.descLinesNumber == 2 ? 10 : 2,
          file: state.file,
        ),
      );
    } else {
      // Fallback to base state
      emit(
        JobsState(
          descLinesNumber: state.descLinesNumber == 2 ? 10 : 2,
          file: state.file,
        ),
      );
    }
  }

  void uploadResume() async {
    final result = await pickFile(isFile: true);
    if (result != null) {
      // Check if we have job details to preserve the state
      if (state is GetJobDetailsSuccessState) {
        final currentState = state as GetJobDetailsSuccessState;
        emit(
          GetJobDetailsSuccessState(
            jobDetails: currentState.jobDetails,
            descLinesNumber: state.descLinesNumber,
            file: result,
          ),
        );
      } else if (state is GetJobsSuccessState) {
        final currentState = state as GetJobsSuccessState;
        emit(
          GetJobsSuccessState(
            jobs: currentState.jobs,
            isGettingAll: currentState.isGettingAll,
            descLinesNumber: state.descLinesNumber,
            file: result,
          ),
        );
      } else {
        // Fallback to base state
        emit(JobsState(descLinesNumber: state.descLinesNumber, file: result));
      }
    }
  }

  void submitJob(File resume, int jobId) async {
    try {
      emit(
        ApplyJobLoadingState(
          descLinesNumber: state.descLinesNumber,
          file: state.file,
        ),
      );
      await jobsRepository.submitJob(resume, jobId);
      emit(
        ApplyJobSuccessState(
          descLinesNumber: state.descLinesNumber,
          file: state.file,
        ),
      );
    } on ApiException catch (e) {
      emit(
        ApplyJobFailureState(
          error: e.failure.message,
          descLinesNumber: state.descLinesNumber,
          file: state.file,
        ),
      );
    }
  }

  void getJobDetails({required int jobId}) async {
    try {
      emit(
        GetJobDetailsLoadingState(
          descLinesNumber: state.descLinesNumber,
          file: state.file,
        ),
      );

      final result = await jobsRepository.getJobDetails(jobId: jobId);

      // Store the job details for later use
      _currentJobDetails = result.job;

      emit(
        GetJobDetailsSuccessState(
          jobDetails: result.job!,
          descLinesNumber: state.descLinesNumber,
          file: state.file,
        ),
      );
    } on ApiException catch (e) {
      emit(
        GetJobDetailsFailureState(
          error: e.failure.message,
          descLinesNumber: state.descLinesNumber,
          file: state.file,
        ),
      );
    }
  }
}
