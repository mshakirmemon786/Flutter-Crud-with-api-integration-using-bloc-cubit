import 'package:flutter_crud_with_api_integration_using_bloc_cubit/modules/user/model/user_model.dart';
import 'package:flutter_crud_with_api_integration_using_bloc_cubit/modules/user/repository/user_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/services/local_storage_service.dart';
import 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final UserRepository _userRepository;
  // ignore: unused_field
  final LocalStorageService _localStorage;

  RegisterCubit({
    UserRepository? userRepository,
    LocalStorageService? localStorage,
  }) : _userRepository = userRepository ?? UserRepository(),
       _localStorage = localStorage ?? LocalStorageService(),
       super(RegisterInitial());

  Future<void> register({
    required String firstName,
    required String lastName,
    String gender = '',
    String country = '',
    required String email,
    required String password,
  }) async {
    emit(RegisterLoading());

    try {
      if (firstName.isEmpty ||
          lastName.isEmpty ||
          gender.isEmpty ||
          country.isEmpty ||
          email.isEmpty ||
          password.isEmpty) {
        emit(const RegisterFailure("Please fill all fields"));
      }
      if (!email.contains('@') || password.length < 6) {
        emit(const RegisterFailure("Invalid email or password"));
        return;
      }

      final user = UserModel(
        firstName: firstName,
        lastName: lastName,
        gender: gender,
        country: country,
        username: email,
        password: password,
      );

      await _userRepository.insertUser(user);

      emit(RegisterSuccess());
    } catch (e) {
      emit(RegisterFailure(e.toString()));
    }
  }
}
