import 'dart:developer';
import 'package:bloc/bloc.dart';
import 'package:ezzalarab/core/classes/failure.dart';
import 'package:ezzalarab/data/models/jobs/JobListModel.dart';
import 'package:ezzalarab/data/repositories/jobs/job_list.dart';

part 'jobs_list_state.dart';

class JobsListCubit extends Cubit<JobsListState> {
  final JobsListRepository jobsListRepository;

  JobsListCubit({required this.jobsListRepository}) : super(JobsListInitial());

  String _currentFilter = 'all';
  List<JobItem> _allLoadedJobs = [];
  int _currentPage = 1;
  int _totalPages = 1;
  bool _isLoadingMore = false;
  final int _perPage = 10;

  Future<void> getJobs({
    String? filter,
    bool skipCache = false, // أضف parameter جديد
  }) async {
    try {
      emit(JobsListLoading());

      if (filter != null) {
        _currentFilter = filter;
      }

      // Reset pagination
      _allLoadedJobs = [];
      _currentPage = 1;
      _isLoadingMore = false;

      String? apiStatus = _getApiStatus(_currentFilter);
      log("📤 Fetching jobs - Page: $_currentPage, Filter: $_currentFilter");
      log("📤 API Status Parameter: $apiStatus");
      log("📤 Skip Cache: $skipCache");

      final result = await jobsListRepository.getJobs(
        status: apiStatus,
        page: _currentPage,
        perPage: _perPage,
        skipCache: skipCache, // مرره للـ Repository
      );

      _allLoadedJobs = result.items ?? [];
      _totalPages = result.meta?.pagination?.totalPages ?? 1;

      log("✅ Jobs loaded: ${_allLoadedJobs.length} jobs");
      log("✅ Total pages: $_totalPages");

      emit(
        JobsListSuccess(
          jobListModel: result,
          currentFilter: _currentFilter,
          allJobs: List.from(_allLoadedJobs),
        ),
      );
    } on ApiException catch (e) {
      log("❌ ApiException: ${e.failure.message}");
      emit(JobsListFailure(message: e.failure.message));
    } catch (e) {
      log("❌ Unknown error: $e");
      emit(JobsListFailure(message: 'Failed to load jobs'));
    }
  }

  Future<void> loadMoreJobs() async {
    if (_isLoadingMore) {
      log("⚠️ Already loading more jobs");
      return;
    }

    if (state is! JobsListSuccess) {
      log("⚠️ Not in success state");
      return;
    }

    final successState = state as JobsListSuccess;

    if (_currentPage >= _totalPages) {
      log(
        "ℹ️ No more pages to load (Current: $_currentPage, Total: $_totalPages)",
      );
      return;
    }

    try {
      _isLoadingMore = true;
      emit(JobsListLoadingMore(currentJobs: List.from(_allLoadedJobs)));

      _currentPage++;

      log("📤 Loading more jobs - Page: $_currentPage/$_totalPages");

      String? apiStatus = _getApiStatus(_currentFilter);

      final result = await jobsListRepository.getJobs(
        status: apiStatus,
        page: _currentPage,
        perPage: _perPage,
      );

      _allLoadedJobs.addAll(result.items ?? []);
      _totalPages = result.meta?.pagination?.totalPages ?? _totalPages;

      log("✅ More jobs loaded: ${result.items?.length ?? 0} jobs");
      log("✅ Total jobs now: ${_allLoadedJobs.length}");

      _isLoadingMore = false;

      emit(
        JobsListSuccess(
          jobListModel: result,
          currentFilter: _currentFilter,
          allJobs: List.from(_allLoadedJobs),
        ),
      );
    } on ApiException catch (e) {
      log("❌ ApiException: ${e.failure.message}");
      _currentPage--;
      _isLoadingMore = false;

      emit(
        JobsListSuccess(
          jobListModel: successState.jobListModel,
          currentFilter: _currentFilter,
          allJobs: List.from(_allLoadedJobs),
        ),
      );
    } catch (e) {
      log("❌ Unknown error: $e");
      _currentPage--;
      _isLoadingMore = false;

      emit(
        JobsListSuccess(
          jobListModel: successState.jobListModel,
          currentFilter: _currentFilter,
          allJobs: List.from(_allLoadedJobs),
        ),
      );
    }
  }

  void changeFilter(String filter) {
    log("🔄 Changing filter from $_currentFilter to $filter");
    _currentFilter = filter;
    getJobs(filter: filter);
  }

  void refresh() {
    log("🔄 Refreshing jobs with current filter: $_currentFilter");
    getJobs(filter: _currentFilter, skipCache: true); // أضف skipCache
  }

  String? _getApiStatus(String filter) {
    switch (filter) {
      case 'all':
        return null; // لا نرسل status parameter
      case 'accepted':
        return 'active'; // نرسل status=active
      case 'closed':
        return 'closed'; // نرسل status=closed
      default:
        return null;
    }
  }
}
