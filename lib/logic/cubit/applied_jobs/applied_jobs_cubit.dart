// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:bloc/bloc.dart';
import 'package:ezzalarab/core/classes/failure.dart';
import 'package:meta/meta.dart';

import 'package:ezzalarab/data/models/jobs/applied_jobs.dart';
import 'package:ezzalarab/data/repositories/jobs/applied_jobs.dart';

part 'applied_jobs_state.dart';

class AppliedJobsCubit extends Cubit<AppliedjobsState> {
  AppliedJobsRepository appliedJobsRepository;
  AppliedJobsCubit({required this.appliedJobsRepository})
    : super(
        AppliedjobsState(
          category: 0,
          inProgrssJobs: [],
          acceptedJobs: [],
          rejectedJobs: [],
        ),
      );

  final appliedJobsStatus = ["in_progress", "accepted", "rejected"];

  void changeCategory(int category) {
    emit(
      AppliedjobsState(
        category: category,
        inProgrssJobs: state.inProgrssJobs,
        acceptedJobs: state.acceptedJobs,
        rejectedJobs: state.rejectedJobs,
      ),
    );
  }

  void getAppliedJobs() async {
    try {
      emit(
        GetAppliedJobsLoadingState(
          category: state.category,
          inProgrssJobs: state.inProgrssJobs,
          acceptedJobs: state.acceptedJobs,
          rejectedJobs: state.rejectedJobs,
        ),
      );
      final result = await appliedJobsRepository.getAppliedJobs();
      final inProgress =
          result.appliedJobs!
              .where(
                (appliedJob) =>
                    appliedJob.status!.toLowerCase() == "in progress",
              )
              .toList();
      final accepted =
          result.appliedJobs!
              .where(
                (appliedJob) => appliedJob.status!.toLowerCase() == "accepted",
              )
              .toList();
      final rejected =
          result.appliedJobs!
              .where(
                (appliedJob) => appliedJob.status!.toLowerCase() == "rejected",
              )
              .toList();

      emit(
        GetAppliedJobsSuccessState(
          inProgrssJobs: inProgress,
          acceptedJobs: accepted,
          rejectedJobs: rejected,
          category: state.category,
        ),
      );
    } on ApiException catch (e) {
      emit(
        GetAppliedJobsFailureState(
          category: state.category,
          error: e.failure.message,
          inProgrssJobs: state.inProgrssJobs,
          acceptedJobs: state.acceptedJobs,
          rejectedJobs: state.rejectedJobs,
        ),
      );
    }
  }
}
