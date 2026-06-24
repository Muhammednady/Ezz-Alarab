part of 'add_jobs_cubit.dart';

abstract class AddJobState {}

class AddJobInitial extends AddJobState {}

class AddJobLoading extends AddJobState {}

class AddJobSuccess extends AddJobState {
  final NewJob job;
  AddJobSuccess({required this.job});
}

// حالة الفشل
class AddJobFailure extends AddJobState {
  final String message;
  AddJobFailure({required this.message});
}
