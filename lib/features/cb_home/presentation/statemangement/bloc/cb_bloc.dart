import 'dart:async';

import 'package:vengatchatapp/features/cb_home/domain/entity/commententity.dart';
import 'package:vengatchatapp/features/cb_home/domain/usecases/cb_usecases.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'cb_event.dart';
part 'cb_state.dart';

class CBBloc extends Bloc<CBEvent, CBState> {
  final GetChatdetailsUsecases cbUsecases;

  CBBloc(
    this.cbUsecases,
  ) : super(CBState.initial()) {
    on<GetUserData>(getUserData);
    on<AddUser>(addUser);
    add(GetUserData());
  }

  FutureOr<void> getUserData(CBEvent event, Emitter emit) async {
    emit(state.copyWith(status: CBdetailstatus.loading));

    final response = await cbUsecases.call();

    response.fold((error) {
      emit(state.copyWith(
        status: CBdetailstatus.error,
      ));
    }, (data) {
      emit(state.copyWith(status: CBdetailstatus.loaded, model: data));
    });
  }

  FutureOr<void> addUser(
    AddUser event,
    Emitter<CBState> emit,
  ) {
    final currentModel = state.model;

    final updatedComments = List<CommentEntity>.from(
      currentModel!.comments,
    )..insert(0, event.comment);

    final updatedModel = CommentPageEntity(
      comments: updatedComments,
      total: currentModel.total + 1,
      skip: currentModel.skip,
      limit: currentModel.limit,
    );

    emit(
      state.copyWith(
          status: CBdetailstatus.loaded,
          model: updatedModel,
          postStatus: CBdetailstatus.posting),
    );
  }
}
