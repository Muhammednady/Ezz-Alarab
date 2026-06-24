part of 'job_application_cubit.dart';

@immutable
abstract class JobApplicationState {
  const JobApplicationState();

  @override
  List<Object?> get props => [];
}

class JobApplicationInitial extends JobApplicationState {}

class JobApplicationLoading extends JobApplicationState {}

class JobApplicationAccepted extends JobApplicationState {}

class JobApplicationRejected extends JobApplicationState {}

class JobApplicationError extends JobApplicationState {
  final String message;

  const JobApplicationError(this.message);

  @override
  List<Object?> get props => [message];
}
