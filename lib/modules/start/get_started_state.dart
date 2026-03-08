import 'package:equatable/equatable.dart';

abstract class GetStartedState extends Equatable {
  const GetStartedState();

  @override
  List<Object> get props => [];
}

class GetStartedInitial extends GetStartedState {}

class NavigateToLogin extends GetStartedState {}