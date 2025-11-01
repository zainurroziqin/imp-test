part of 'post_cubit.dart';

sealed class PostState extends Equatable {
  const PostState();

  @override
  List<Object> get props => [];
}

final class PostInitial extends PostState {}

final class PostStateLoading extends PostState {
  final List<PostEntity> oldData;
  final bool isFirstFetch;
  const PostStateLoading(this.oldData, {this.isFirstFetch = false});
}

final class PostStateSuccess extends PostState {
  final List<PostEntity> data;
  const PostStateSuccess({required this.data});
}

final class PostStateError extends PostState {
  final String message;
  const PostStateError({required this.message});
}
