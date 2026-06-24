import 'package:bloc/bloc.dart';
import '../../../constants/app_images_path.dart';
import '../../../data/models/local_details_actions.dart';
import 'package:meta/meta.dart';

part 'jobs_state.dart';

class JobsCubit extends Cubit<JobsState> {
  JobsCubit() : super(JobsInitial());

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
}
