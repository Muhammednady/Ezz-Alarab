part of 'jobs_list_cubit.dart';

abstract class JobsListState {}

class JobsListInitial extends JobsListState {}

class JobsListLoading extends JobsListState {}

class JobsListLoadingMore extends JobsListState {
  final List<JobItem> currentJobs;
  JobsListLoadingMore({required this.currentJobs});
}

class JobsListSuccess extends JobsListState {
  final JobListModel jobListModel;
  final String currentFilter;
  final List<JobItem> allJobs;

  JobsListSuccess({
    required this.jobListModel,
    required this.currentFilter,
    required this.allJobs,
  });

  /// ✅ لا نحتاج فلترة محلية لأن الـ API يرجع الداتا مفلترة
  /// الـ API بيرجع jobs حسب الـ status اللي طلبناه
  List<JobItem> get filteredJobs {
    return allJobs;
  }

  bool get hasMorePages {
    final pagination = jobListModel.meta?.pagination;
    if (pagination == null) return false;
    return pagination.currentPage! < pagination.totalPages!;
  }
}

class JobsListFailure extends JobsListState {
  final String message;
  JobsListFailure({required this.message});
}
