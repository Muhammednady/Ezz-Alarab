part of 'applied_jobs_cubit.dart';

@immutable
class AppliedjobsState {
  final int category;
    final List<AppliedJob> inProgrssJobs;
  final List<AppliedJob> acceptedJobs;
  final List<AppliedJob> rejectedJobs;

  AppliedjobsState({required this.inProgrssJobs,required this.acceptedJobs,required this.rejectedJobs, required this.category});
}

class GetAppliedJobsLoadingState extends AppliedjobsState {
  GetAppliedJobsLoadingState({required super.category, required super.inProgrssJobs, required super.acceptedJobs, required super.rejectedJobs});
}

class GetAppliedJobsSuccessState extends AppliedjobsState {

  GetAppliedJobsSuccessState({
    required super.inProgrssJobs,
    required super.acceptedJobs,
    required super.rejectedJobs,
    required super.category,
  });
}

class GetAppliedJobsFailureState extends AppliedjobsState {
  final String error;
  GetAppliedJobsFailureState({required this.error, required super.category, required super.inProgrssJobs, required super.acceptedJobs, required super.rejectedJobs});
}
