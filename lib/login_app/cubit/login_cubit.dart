import 'package:counter_app/login_app/cubit/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginState.initial());

  Future<void> login(String email, String password) async {
    emit(state.copyWith(isLoading: true, error: null));

    await Future.delayed(Duration(seconds: 2));

    if (email == "test" && password == "123") {
      emit(state.copyWith(isLoading: false, isSuccess: true));
    } else {
      emit(state.copyWith(isLoading: false, error: "Invalid credentials"));
    }
  }
}
