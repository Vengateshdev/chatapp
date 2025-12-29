part of 'cb_bloc.dart';

sealed class CBEvent extends Equatable {
  const CBEvent();

  @override
  List<Object> get props => [];
}

class GetUserData extends CBEvent {
  const GetUserData();

  @override
  List<Object> get props => [];
}

class AddUser extends CBEvent {
  final CommentEntity comment;

  const AddUser(this.comment);
}
