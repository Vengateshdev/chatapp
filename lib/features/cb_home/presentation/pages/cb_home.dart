import 'package:vengatchatapp/core/utils/last_seen_utils.dart';
import 'package:vengatchatapp/core/utils/user_utils.dart';
import 'package:vengatchatapp/features/cb_home/domain/entity/commententity.dart';
import 'package:vengatchatapp/features/cb_home/presentation/pages/cb_deails.dart';
import 'package:vengatchatapp/features/cb_home/presentation/statemangement/bloc/cb_bloc.dart';
import 'package:vengatchatapp/features/cb_home/presentation/widgets/cb_histiory_list.dart';
import 'package:vengatchatapp/features/cb_home/presentation/widgets/cb_topuser_select.dart';
import 'package:vengatchatapp/features/cb_home/presentation/widgets/cb_user_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CBHome extends StatefulWidget {
  const CBHome({super.key});

  @override
  State<CBHome> createState() => _CBHomeState();
}

class _CBHomeState extends State<CBHome> {
  bool userlist = true;
  bool showdetails = true;

  _switchtTab() {
    setState(() {
      userlist = !userlist;
    });
  }

  _onclickdetailsPage(List<CommentEntity> comments, int index) {
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => CbDetails(
                  comments: comments,
                  name: comments[index].user.fullName,
                  lastSeen: getRandomLastSeen(),
                )));
  }

  _addUser() {
    final newComment = generateRandomComment();
    context.read<CBBloc>().add(AddUser(newComment));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        appBar: AppBar(
          surfaceTintColor: Colors.transparent,
          toolbarHeight: 80,
          titleSpacing: 0,
          centerTitle: true,
          title: CBTopUserChat(userlist: userlist, oncilck: _switchtTab),
        ),
        body: BlocConsumer<CBBloc, CBState>(
          listener: (context, state) {
            if (state.status == CBdetailstatus.error) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Something went wrong')),
              );
            }
            if (state.postStatus == CBdetailstatus.posting) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    '${state.model?.comments[0].user.fullName ?? ''} Added Successfully',
                  ),
                ),
              );
            }
          },
          builder: (context, state) {
            return _buildBodySwitch(state);
          },
        ),
        floatingActionButton: _buildFloatActionBtn());
  }

  Widget _buildBodySwitch(CBState state) {
    return switch (state.status) {
      CBdetailstatus.loading =>
        const Center(child: CircularProgressIndicator()),
      CBdetailstatus.loaded => _buildUsernChatHistory(state.model!.comments),
      CBdetailstatus.error => const Center(child: Text('Failed to load data')),
      _ => const SizedBox(),
    };
  }

  Widget _buildUsernChatHistory(List<CommentEntity> comments) {
    return Column(
      children: [
        Divider(
          color: Theme.of(context).colorScheme.tertiary,
        ),
        userlist ? _buildUserlist(comments) : _buildChatHistorylist(comments),
      ],
    );
  }

  Widget _buildUserlist(List<CommentEntity> comments) {
    return Expanded(
      child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          itemCount: comments.length,
          itemBuilder: (context, index) {
            return CBUserCard(
              model: comments[index],
              lastSeen: getRandomLastSeen(),
            );
          }),
    );
  }

  Widget _buildChatHistorylist(List<CommentEntity> comments) {
    return Expanded(
      child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: comments.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                _onclickdetailsPage(comments, index);
              },
              child: CBUserHistoryCard(
                model: comments[index],
                lastSeen: getRandomLastSeen(),
              ),
            );
          }),
    );
  }

  Widget _buildFloatActionBtn() {
    return userlist
        ? FloatingActionButton(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100),
            ),
            onPressed: () {
              _addUser();
            },
            child: const Icon(Icons.add),
          )
        : SizedBox.shrink();
  }
}
