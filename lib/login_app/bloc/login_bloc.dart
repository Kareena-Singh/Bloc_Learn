import 'package:counter_app/login_app/bloc/login_event.dart';
import 'package:counter_app/login_app/bloc/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginState.initial()) {
    on<LoginRequested>((event, emit) async {
      emit(state.copyWith(isLoading: true, error: null));

      try {
        await Future.delayed(const Duration(seconds: 2));

        if (event.email == "test@gmail.com" && event.password == "123456") {
          emit(state.copyWith(isLoading: false, isSuccess: true));
        } else {
          emit(state.copyWith(isLoading: false, error: "Invalid credentials"));
        }
      } catch (e) {
        emit(state.copyWith(isLoading: false, error: e.toString()));
      }
    });
  }
}
