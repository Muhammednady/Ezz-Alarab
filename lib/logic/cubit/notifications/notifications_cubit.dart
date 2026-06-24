import 'package:bloc/bloc.dart';
part 'notifications_state.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit() : super(NotificationsState(all: true));

  getAllOrUnread(value){
    emit(NotificationsState(all: value));
  }

  // getUnread(){
  //   emit(NotificationsState(all: false));
  // }



}


