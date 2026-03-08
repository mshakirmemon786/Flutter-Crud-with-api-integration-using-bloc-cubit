import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/services/local_storage_service.dart';
import '../../user/model/user_model.dart';
import '../../user/repository/user_repository.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LocalStorageService _localStorage;
  final UserRepository _userRepository;

  LoginCubit({
    LocalStorageService? localStorage,
    UserRepository? userRepository,
  }) : _localStorage = localStorage ?? LocalStorageService(),
       _userRepository = userRepository ?? UserRepository(),
       super(LoginInitial());

  Future<void> login(String email, String password) async {
    emit(LoginLoading());

    try {
      final UserModel? user = await _userRepository.login(email, password);

      if (email.isEmpty || password.isEmpty) {
        emit(const LoginFailure("Email and Password is Required"));
      } else if (user != null) {
        await _localStorage.saveToken("dummy_token");
        emit(LoginSuccess());
      } else {
        emit(const LoginFailure("Invalid email or password"));
      }
    } catch (e) {
      emit(LoginFailure(e.toString()));
    }
  }

  Future<void> logout() async {
    await _localStorage.clearToken();
    emit(LoginInitial());
  }
}
