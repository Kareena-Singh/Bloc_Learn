class LoginState {
  final bool isLoading;
  final String? error;
  final bool isSuccess;

  LoginState({required this.isLoading, this.error, required this.isSuccess});

  factory LoginState.initial() =>
      LoginState(isLoading: false, error: null, isSuccess: false);

  LoginState copyWith({bool? isLoading, String? error, bool? isSuccess}) {
    return LoginState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }
}
