part of 'internet_bloc.dart';

@immutable
sealed class InternetState {}

final class InternetInitial extends InternetState {}

class InternetConnected extends InternetState {

  InternetConnected({required this.internetStatus});
  final InternetStatus internetStatus;
}

class InternetDisConnected extends InternetState {}
