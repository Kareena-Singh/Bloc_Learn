import 'package:counter_app/api_app/cubit/product_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit() : super(ProductState.initial());

  Future<void> fetchProducts() async {
    emit(state.copyWith(isLoading: true));

    try {
      await Future.delayed(Duration(seconds: 2));

      final fakeData = ["Apple", "Banana", "Mango"];
      emit(state.copyWith(isLoading: false, data: fakeData));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: "Failed"));
    }
  }
}
