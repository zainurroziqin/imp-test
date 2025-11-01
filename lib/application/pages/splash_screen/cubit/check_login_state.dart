part of 'check_login_cubit.dart';

sealed class CheckLoginState extends Equatable {
  const CheckLoginState();

  @override
  List<Object> get props => [];
}

final class CheckLoginInitial extends CheckLoginState {}

final class CheckLoginStateIsLogged extends CheckLoginState {}

final class CheckLoginStateIsNotLogged extends CheckLoginState {}
