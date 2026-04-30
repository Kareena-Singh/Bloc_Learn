import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit<int> {
  CounterCubit() : super(0); // initial state

  void increment() {
    emit(state + 1); // update state
  }

  void decrement() => emit(state - 1);
}
