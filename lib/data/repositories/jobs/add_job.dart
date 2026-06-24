// repositories/job/job_repository.da

import 'package:ezzalarab/data/models/jobs/new_job.dart';
import 'package:ezzalarab/data/providers/jobs/add_job.dart';

class AddJobRepository {
  final AddJobProvider addjobProvider;

  AddJobRepository({required this.addjobProvider});

  Future<NewJob> addJob({required Map<String, dynamic> data}) async {
    try {
      final result = await addjobProvider.addJob(data: data);

      // final jobData = result['data'] ?? result['job'] ?? result;

      return NewJob.fromJson(result);
    } catch (e) {
      rethrow;
    }
  }
}
