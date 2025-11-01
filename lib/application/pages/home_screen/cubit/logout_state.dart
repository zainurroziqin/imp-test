part of 'logout_cubit.dart';

sealed class LogoutState extends Equatable {
  const LogoutState();

  @override
  List<Object> get props => [];
}

final class LogoutInitial extends LogoutState {}

final class LogoutStateLoading extends LogoutState {}

final class LogoutStateSuccess extends LogoutState {
  final String message;
  const LogoutStateSuccess({required this.message});
}
