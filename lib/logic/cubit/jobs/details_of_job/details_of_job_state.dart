part of 'details_of_job_cubit.dart';

abstract class DetailsOfJobState {}

class DetailsOfJobInitial extends DetailsOfJobState {}

class DetailsOfJobLoading extends DetailsOfJobState {}

class DetailsOfJobSuccess extends DetailsOfJobState {
  final DetailsOfJobModel detailsOfJobModel;
  DetailsOfJobSuccess({required this.detailsOfJobModel});
}

class DetailsOfJobFailure extends DetailsOfJobState {
  final String message;
  DetailsOfJobFailure({required this.message});
}

// Applicants States
class ApplicantsLoading extends DetailsOfJobState {
  final DetailsOfJobModel detailsOfJobModel;
  ApplicantsLoading({required this.detailsOfJobModel});
}

class ApplicantsSuccess extends DetailsOfJobState {
  final DetailsOfJobModel detailsOfJobModel;
  final JobApplicantsModel applicantsModel;
  ApplicantsSuccess({
    required this.detailsOfJobModel,
    required this.applicantsModel,
  });
}

class ApplicantsFailure extends DetailsOfJobState {
  final DetailsOfJobModel detailsOfJobModel;
  final String message;
  ApplicantsFailure({required this.detailsOfJobModel, required this.message});
}

// Job Status States
class JobStatusChanging extends DetailsOfJobState {
  final DetailsOfJobModel detailsOfJobModel;
  JobStatusChanging({required this.detailsOfJobModel});
}

class JobStatusChanged extends DetailsOfJobState {
  final DetailsOfJobModel detailsOfJobModel;
  JobStatusChanged({required this.detailsOfJobModel});
}

class JobStatusChangeFailure extends DetailsOfJobState {
  final DetailsOfJobModel detailsOfJobModel;
  final String message;
  JobStatusChangeFailure({
    required this.detailsOfJobModel,
    required this.message,
  });
}

// ✅ Job Update States
class JobUpdating extends DetailsOfJobState {}

class JobUpdated extends DetailsOfJobState {
  final DetailsOfJobModel detailsOfJobModel;
  JobUpdated({required this.detailsOfJobModel});
}

class JobUpdateFailure extends DetailsOfJobState {
  final String message;
  JobUpdateFailure({required this.message});
}
