import 'package:bloc/bloc.dart';
import 'package:ezzalarab/core/classes/cache_helper.dart';
part 'homepage_state.dart';

class HomepageCubit extends Cubit<HomepageState> {
  HomepageCubit() : super(HomepageState(currentStep: 0, isVendor: false));

  void changeStep(int step) {
    emit(HomepageState(currentStep: step, isVendor: state.isVendor));
  }

  void changeRole({bool? isVendor}) {
    // SwitchBusinessRepository(switchBusinessProvider: SwitchBusinessProvider())
    //     .switchUser()
    //     .then((_) {
          
    //     })
    //     .catchError((error) {});
    if (isVendor == null) {
            CacheHelper.storeRole(true);
            emit(
              HomepageState(
                currentStep: state.currentStep,
                isVendor: !state.isVendor,
              ),
            );
            return;
          }
          emit(
            HomepageState(currentStep: state.currentStep, isVendor: isVendor),
          );
  }

}
