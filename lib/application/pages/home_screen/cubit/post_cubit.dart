import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:imp_test/core/failure_message.dart';
import 'package:imp_test/domain/model/post_entity.dart';
import 'package:imp_test/domain/usecases/auth_usecases.dart';
import 'package:imp_test/domain/usecases/post_usecases.dart';

part 'post_state.dart';

class PostCubit extends Cubit<PostState> {
  PostCubit(this.postUsecases, this.authUsecases) : super(PostInitial());
  final PostUsecases postUsecases;
  final AuthUsecases authUsecases;

  int page = 0;
  List<PostEntity> data = [];

  void getPosts() async {
    if (state is PostStateLoading) return;
    final currentState = state;
    bool isFirstFetch = false;
    List<PostEntity> oldData = [];
    if (currentState is PostStateSuccess) {
      oldData = currentState.data;
    } else if (currentState is PostStateLoading) {
      oldData = currentState.oldData;
      isFirstFetch = currentState.isFirstFetch;
    }

    if (!isClosed) {
      emit(
        PostStateLoading(
          oldData,
          isFirstFetch: page == 0 ? true : isFirstFetch,
        ),
      );
    }

    data = (state as PostStateLoading).oldData;
    final failureOrSuccess = await postUsecases.getPosts(10, page);

    failureOrSuccess.fold(
      (l) {
        if (data.isEmpty) {
          if (!isClosed) {
            emit(
              PostStateError(message: FailureMessage.mapFailureToMessage(l)),
            );
          }
        } else {
          if (!isClosed) emit(PostStateSuccess(data: data));
        }
      },
      (r) {
        if (r.isNotEmpty) {
          page = page + 10;
          data.addAll(r);
          if (!isClosed) emit(PostStateSuccess(data: data));
        } else {
          if (!isClosed) emit(PostStateSuccess(data: data));
        }
      },
    );
  }

  void resetPage() {
    page = 0;
    data.clear();
  }
}
