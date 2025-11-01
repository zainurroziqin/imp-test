import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:imp_test/domain/usecases/auth_usecases.dart';

part 'logout_state.dart';

class LogoutCubit extends Cubit<LogoutState> {
  LogoutCubit(this.authUsecases) : super(LogoutInitial());
  final AuthUsecases authUsecases;

  void logout() async {
    emit(LogoutStateLoading());
    await authUsecases.deleteUser();
    authUsecases.removeAuthorization();
    emit(LogoutStateSuccess(message: 'Logout success'));
  }
}
