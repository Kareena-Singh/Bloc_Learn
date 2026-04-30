class ProductState {
  final bool isLoading;
  final List<String> data;
  final String? error;

  ProductState({
    required this.isLoading,
    required this.data,
    this.error,
  });

  factory ProductState.initial() =>
      ProductState(isLoading: false, data: []);

  ProductState copyWith({
    bool? isLoading,
    List<String>? data,
    String? error,
  }) {
    return ProductState(
      isLoading: isLoading ?? this.isLoading,
      data: data ?? this.data,
      error: error,
    );
  }
}