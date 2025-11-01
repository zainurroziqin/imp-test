part of 'login_cubit.dart';

sealed class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object> get props => [];
}

final class LoginInitial extends LoginState {}

final class LoginStateLoading extends LoginState {}

final class LoginStateSuccess extends LoginState {
  final String message;
  const LoginStateSuccess({required this.message});
}

final class LoginStateError extends LoginState {
  final String message;
  const LoginStateError({required this.message});
}
