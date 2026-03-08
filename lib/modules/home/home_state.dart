import '../user/model/user_model.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<UserModel> users;
  HomeLoaded({required this.users});
}

class HomeError extends HomeState {
  final String message;
  HomeError({required this.message});
}