part of 'internet_bloc.dart';

@immutable
sealed class InternetEvent {}

class InternetConnectedEvent extends InternetEvent{

  InternetConnectedEvent({required this.internetStatus});
  final InternetStatus internetStatus;
}


class InternetNotConnectedEvent extends InternetEvent{}
