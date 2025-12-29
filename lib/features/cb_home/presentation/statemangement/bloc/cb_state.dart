part of 'cb_bloc.dart';

enum CBdetailstatus { initial, loading, loaded, error, posting, networkerror }

class CBState extends Equatable {
  final CBdetailstatus status;
  final CBdetailstatus postStatus;
  final CommentPageEntity? model;
  const CBState({
    required this.status,
    required this.postStatus,
    this.model,
  });

  static CBState initial() => const CBState(
        status: CBdetailstatus.initial,
        postStatus: CBdetailstatus.initial,
      );

  CBState copyWith({
    CBdetailstatus? status,
    CBdetailstatus? postStatus,
    CommentPageEntity? model,
  }) {
    return CBState(
      status: status ?? this.status,
      postStatus: postStatus ?? this.postStatus,
      model: model ?? this.model,
    );
  }

  @override
  List<Object?> get props => [
        status,
        postStatus,
        model,
      ];
}
