import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'services_location_state.dart';

class ServicesLocationCubit extends Cubit<ServicesLocationState> {
  ServicesLocationCubit() : super(ServicesLocationInitial());
}
