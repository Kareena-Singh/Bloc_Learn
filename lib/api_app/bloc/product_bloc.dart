import 'package:counter_app/api_app/bloc/product_event.dart';
import 'package:counter_app/api_app/bloc/product_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductBloc() : super(ProductState.initial()) {
    on<LoadProducts>((event, emit) async {
      emit(state.copyWith(isLoading: true, error: null));

      try {
        await Future.delayed(const Duration(seconds: 2));

        final fakeData = ["Apple", "Banana", "Mango"];
        emit(state.copyWith(isLoading: false, data: fakeData));
      } catch (e) {
        emit(state.copyWith(isLoading: false, error: e.toString()));
      }
    });
  }
}
