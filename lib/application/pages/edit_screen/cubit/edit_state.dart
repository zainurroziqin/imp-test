part of 'edit_cubit.dart';

sealed class EditState extends Equatable {
  const EditState();

  @override
  List<Object> get props => [];
}

final class EditInitial extends EditState {}

final class EditStateLoading extends EditState {}

final class EditStateSuccess extends EditState {
  final String message;
  const EditStateSuccess({required this.message});
}

final class EditStateError extends EditState {
  final String message;
  const EditStateError({required this.message});
}
