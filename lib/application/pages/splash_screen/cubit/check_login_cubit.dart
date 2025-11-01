import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:imp_test/domain/usecases/auth_usecases.dart';

part 'check_login_state.dart';

class CheckLoginCubit extends Cubit<CheckLoginState> {
  CheckLoginCubit(this.authUsecases) : super(CheckLoginInitial());
  final AuthUsecases authUsecases;

  void checkLogin() async {
    final user = await authUsecases.getUser();
    if (user != null) {
      authUsecases.updateAuthorization(user.accessToken ?? "");
      emit(CheckLoginStateIsLogged());
    } else {
      emit(CheckLoginStateIsNotLogged());
    }
  }
}
