import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:imp_test/core/failure_message.dart';
import 'package:imp_test/domain/usecases/auth_usecases.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this.authUsecases) : super(LoginInitial());
  final AuthUsecases authUsecases;

  void login(String username, String password) async {
    emit(LoginStateLoading());
    final result = await authUsecases.login(username, password);
    if (!isClosed) {
      result.fold(
        (l) => emit(
          LoginStateError(message: FailureMessage.mapFailureToMessage(l)),
        ),
        (r) {
          authUsecases.saveUser(r);
          authUsecases.updateAuthorization(r.accessToken ?? "");
          emit(LoginStateSuccess(message: "Login successful"));
        },
      );
    }
  }
}
