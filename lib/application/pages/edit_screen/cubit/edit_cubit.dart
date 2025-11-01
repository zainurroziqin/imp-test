import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:imp_test/core/failure_message.dart';
import 'package:imp_test/domain/usecases/auth_usecases.dart';
import 'package:imp_test/domain/usecases/post_usecases.dart';

part 'edit_state.dart';

class EditCubit extends Cubit<EditState> {
  EditCubit(this.postUsecases, this.authUsecases) : super(EditInitial());
  final PostUsecases postUsecases;
  final AuthUsecases authUsecases;

  void updatePost(int id, String title, String body) async {
    emit(EditStateLoading());
    final failureOrSuccess = await postUsecases.updatePost(id, title, body);
    if (!isClosed) {
      failureOrSuccess.fold(
        (l) => emit(
          EditStateError(message: FailureMessage.mapFailureToMessage(l)),
        ),
        (r) => emit(EditStateSuccess(message: "Post updated successfully")),
      );
    }
  }

  void addPost(String title, String body) async {
    emit(EditStateLoading());
    final user = await authUsecases.getUser();
    if (user == null) emit(EditStateError(message: "User not logged in"));
    final failureOrSuccess = await postUsecases.addPost(title, body, user!.id!);
    if (!isClosed) {
      failureOrSuccess.fold(
        (l) => emit(
          EditStateError(message: FailureMessage.mapFailureToMessage(l)),
        ),
        (r) => emit(EditStateSuccess(message: "Post added successfully")),
      );
    }
  }

  void deletePost(int id) async {
    emit(EditStateLoading());
    final failureOrSuccess = await postUsecases.deletePost(id);
    if (!isClosed) {
      failureOrSuccess.fold(
        (l) => emit(
          EditStateError(message: FailureMessage.mapFailureToMessage(l)),
        ),
        (r) => emit(EditStateSuccess(message: "Post deleted successfully")),
      );
    }
  }
}
