import 'package:bloc/bloc.dart';
import '../../../constants/app_images_path.dart';
import '../../../data/models/local_details_actions.dart';
import 'package:meta/meta.dart';

part 'lawyer_state.dart';

class LawyerCubit extends Cubit<LawyerState> {
  LawyerCubit() : super(LawyerInitial());

  final localActions = [
    LocalDetailsActions(
      icon: AppImages.www,
      title: "website",
      onPressed: () {},
    ),
    LocalDetailsActions(
      icon: AppImages.messaging,
      title: "message",
      onPressed: () {},
    ),
    LocalDetailsActions(
      icon: AppImages.phone,
      title: "call",
      onPressed: () {},
    ),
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
