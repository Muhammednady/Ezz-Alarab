part of 'jobs_cubit.dart';

class JobsState {
  final int descLinesNumber;
  final File? file;

  JobsState({required this.descLinesNumber, required this.file});
}

final class GetJobsLoadingState extends JobsState {
  final bool isGettingAll;

  GetJobsLoadingState({
    required this.isGettingAll,
    required super.descLinesNumber,
    required super.file,
  });
}

final class GetJobsSuccessState extends JobsState {
  final List<Job> jobs;
  final bool isGettingAll;

  GetJobsSuccessState({
    required this.isGettingAll,
    this.jobs = const [],
    required super.descLinesNumber,
    required super.file,
  });
}

final class GetJobsFailureState extends JobsState {
  final String error;

  GetJobsFailureState({
    required this.error,
    required super.descLinesNumber,
    required super.file,
  });
}

class ApplyJobLoadingState extends JobsState {
  ApplyJobLoadingState({required super.descLinesNumber, required super.file});
}

class ApplyJobSuccessState extends JobsState {
  ApplyJobSuccessState({required super.descLinesNumber, required super.file});
}

class ApplyJobFailureState extends JobsState {
  final String error;
  ApplyJobFailureState({
    required super.descLinesNumber,
    required super.file,
    required this.error,
  });
}

// Job Details States
class GetJobDetailsLoadingState extends JobsState {
  GetJobDetailsLoadingState({
    required super.descLinesNumber,
    required super.file,
  });
}

class GetJobDetailsSuccessState extends JobsState {
  final JobDetails jobDetails;

  GetJobDetailsSuccessState({
    required this.jobDetails,
    required super.descLinesNumber,
    required super.file,
  });
}

class GetJobDetailsFailureState extends JobsState {
  final String error;

  GetJobDetailsFailureState({
    required this.error,
    required super.descLinesNumber,
    required super.file,
  });
}
