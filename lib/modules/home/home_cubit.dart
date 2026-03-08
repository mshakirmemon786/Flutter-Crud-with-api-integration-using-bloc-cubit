import 'package:flutter_bloc/flutter_bloc.dart';
import '../user/model/user_model.dart';
import '../user/repository/user_repository.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final UserRepository _repository;
  HomeCubit(this._repository) : super(HomeInitial());

  void fetchUsers() async {
    emit(HomeLoading());
    try {
      final users = await _repository.getAllUsers();
      emit(HomeLoaded(users: users));
    } catch (e) {
      emit(HomeError(message: e.toString()));
    }
  }

  void deleteUser(String? id) async {
    try {
      await _repository.deleteUser(id);
      fetchUsers();
    } catch (e) {
      emit(HomeError(message: e.toString()));
    }
  }

  void editUser(UserModel updatedUser, String? password) async {
    try {
      await _repository.updateUser(updatedUser, password: password);
      fetchUsers();
    } catch (e) {
      emit(HomeError(message: e.toString()));
    }
  }
}
