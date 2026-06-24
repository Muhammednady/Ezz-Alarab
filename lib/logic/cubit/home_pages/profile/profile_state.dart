part of 'profile_cubit.dart';

@immutable
sealed class ProfileState {}

final class ProfileInitial extends ProfileState {}



class ProfileLoadingLoggedOut extends ProfileState {}

class ProfileSuccessLoggedOut extends ProfileState {}

class ProfileFailureLoggedOut extends ProfileState {}
