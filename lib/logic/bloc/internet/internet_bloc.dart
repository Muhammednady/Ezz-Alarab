// import 'dart:async';

// import 'package:bloc/bloc.dart';
// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:flutter/material.dart';
// import '../../../constants/app_pages_names.dart';
// import '../../../constants/enums.dart';
// import 'package:rename/platform_file_editors/abs_platform_file_editor.dart';

// part 'internet_event.dart';
// part 'internet_state.dart';

// class InternetBloc extends Bloc<InternetEvent, InternetState> {
//   InternetBloc(this._connectivity, this.navKey) : super(InternetInitial()) {
//     on<InternetEvent>((event, emit) async {
//       logger.e(event);
//       if (event is InternetConnectedEvent) {
//         if (isFirstRun == 1) {
//           navKey.currentState!.pop();
//           emit(InternetConnected(internetStatus: event.internetStatus));
//         }
//       }
//       if (event is InternetNotConnectedEvent) {
//         isFirstRun = 1;
//         navKey.currentState!.pushNamed(AppPagesNames.INTERNET_CONNECTION);
//         await Future.delayed(const Duration(seconds: 1)).then((value) {
//           emit(InternetDisConnected());
//         });
//       }
//     });

//     checkInternetConnectedness();
//   }
//   final Connectivity _connectivity;
//   final GlobalKey<NavigatorState> navKey;
//   late StreamSubscription<List<ConnectivityResult>> result;
//   int isFirstRun = 0;

//   void checkInternetConnectedness() {
//     result = _connectivity.onConnectivityChanged.listen((data) {
//       if (data == ConnectivityResult.wifi) {
//         add(InternetConnectedEvent(internetStatus: InternetStatus.Wifi));
//       } else if (data == ConnectivityResult.mobile) {
//         add(InternetConnectedEvent(internetStatus: InternetStatus.Mobile));
//       } else if (data == ConnectivityResult.none) {
//         add(InternetNotConnectedEvent());
//       }
//     });
//   }

//   String? getCurrentRoute() {
//     final currentRoute = navKey.currentState?.context;

//     if (currentRoute != null) {
//       return ModalRoute.of(currentRoute)?.settings.name;
//     }
//     return null;
//   }

//   Future<void> checkConnection() async {
//     final result = await Connectivity().checkConnectivity();
//     logger.d(result);

//     if (result == ConnectivityResult.wifi) {
//       add(InternetConnectedEvent(internetStatus: InternetStatus.Wifi));
//     } else if (result.single == ConnectivityResult.mobile) {
//       add(InternetConnectedEvent(internetStatus: InternetStatus.Mobile));
//     } else if (result.single == ConnectivityResult.none) {
//       add(InternetNotConnectedEvent());
//     }
//   }

//   void emitInternetConnected(InternetStatus internetStatus) =>
//       // ignore: invalid_use_of_visible_for_testing_member
//       emit(InternetConnected(internetStatus: internetStatus));

//   void emitInternetDisconnected() =>
//       // ignore: invalid_use_of_visible_for_testing_member
//       emit(InternetDisConnected());

//   @override
//   Future<void> close() {
//     result.cancel();
//     // TODO: implement close
//     return super.close();
//   }
// }


import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import '../../../constants/app_pages_names.dart';
import '../../../constants/enums.dart';

part 'internet_event.dart';
part 'internet_state.dart';

class InternetBloc extends Bloc<InternetEvent, InternetState> {
  InternetBloc(this._connectivity, this.navKey) : super(InternetInitial()) {
    on<InternetConnectedEvent>((event, emit) {
      if (_hasPushedNoInternetScreen) {
        if (navKey.currentState?.canPop() ?? false) {
          navKey.currentState?.pop();
        }
      }
      _hasPushedNoInternetScreen = false;
      emit(InternetConnected(internetStatus: event.internetStatus));
    });

    on<InternetNotConnectedEvent>((event, emit) {
      if (!_hasPushedNoInternetScreen) {
        _hasPushedNoInternetScreen = true;

        WidgetsBinding.instance.addPostFrameCallback((_) {
          navKey.currentState?.pushNamed(AppPagesNames.INTERNET_CONNECTION);
        });
      }

      emit(InternetDisConnected());
    });

    _startListening();
  }

  final Connectivity _connectivity;
  final GlobalKey<NavigatorState> navKey;

  /// ❗ FIX: connectivity_plus DOES NOT return List<ConnectivityResult>
  late StreamSubscription<ConnectivityResult> result;

  bool _hasPushedNoInternetScreen = false;

  // ---------------- LISTENER ----------------
  void _startListening() {
    result = _connectivity.onConnectivityChanged.listen((rawEvent) {
      // Some platforms MAY send a list inside event
      ConnectivityResult res;

      res = rawEvent.isNotEmpty ? rawEvent.first : ConnectivityResult.none;
    
      if (res == ConnectivityResult.wifi) {
        add(InternetConnectedEvent(internetStatus: InternetStatus.Wifi));
      } else if (res == ConnectivityResult.mobile) {
        add(InternetConnectedEvent(internetStatus: InternetStatus.Mobile));
      } else {
        add(InternetNotConnectedEvent());
      }
    }) as StreamSubscription<ConnectivityResult>;
  }

  // ---------------- MANUAL CHECK ----------------
  Future<void> checkConnection() async {
    final res = await Connectivity().checkConnectivity();

    if (res == ConnectivityResult.wifi) {
      add(InternetConnectedEvent(internetStatus: InternetStatus.Wifi));
    } else if (res == ConnectivityResult.mobile) {
      add(InternetConnectedEvent(internetStatus: InternetStatus.Mobile));
    } else {
      add(InternetNotConnectedEvent());
    }
  }

  // ---------------- CLOSE ----------------
  @override
  Future<void> close() {
    result.cancel();
    return super.close();
  }
}

