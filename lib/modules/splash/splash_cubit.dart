import 'package:flutter_bloc/flutter_bloc.dart';
import 'splash_state.dart';
import '../../core/services/local_storage_service.dart'; // Token check ke liye

class SplashCubit extends Cubit<SplashState> {
  final LocalStorageService _localStorage;

  SplashCubit(this._localStorage) : super(SplashInitial());

  void checkLoginStatus() async {
    emit(SplashLoading());

    await Future.delayed(const Duration(seconds: 3));

    final token = await _localStorage.getToken();
    if (token != null && token.isNotEmpty) {
      emit(NavigateToHome());
    } else {
      emit(NavigateToGetStarted());
    }
  }
}
