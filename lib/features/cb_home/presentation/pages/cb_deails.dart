import 'package:vengatchatapp/core/utils/string_utils.dart';
import 'package:vengatchatapp/features/cb_home/domain/entity/commententity.dart';
import 'package:vengatchatapp/features/cb_home/presentation/widgets/cb_avatar.dart';
import 'package:vengatchatapp/features/cb_home/presentation/widgets/cb_chatcard.dart';
import 'package:vengatchatapp/features/cb_home/presentation/widgets/cb_details_appbar.dart';
import 'package:flutter/material.dart';

class CbDetails extends StatefulWidget {
  final List<CommentEntity> comments;
  final String name;
  final String lastSeen;
  const CbDetails({
    super.key,
    required this.comments,
    required this.name,
    required this.lastSeen,
  });

  @override
  State<CbDetails> createState() => _CbDetailsState();
}

class _CbDetailsState extends State<CbDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            floating: false,
            snap: false,
            elevation: 0,
            centerTitle: false,
            surfaceTintColor: Colors.transparent,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            leadingWidth: 30,
            title: CbDetailsAppbar(
              name: widget.name,
              lastSeen: widget.lastSeen,
            ),
          ),
          SliverToBoxAdapter(
            child: Divider(
              color: Theme.of(context).colorScheme.tertiary,
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                if (index % 2 == 0) {
                  return _buildOwnMessage(widget.comments[index]);
                }
                return _buildreplyMsg(widget.comments[index]);
              },
              childCount: widget.comments.length,
            ),
          ),
        ],
      ),
    );
  }

  _buildOwnMessage(CommentEntity comment) {
    return Padding(
      padding: const EdgeInsets.only(top: 15, right: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CBChatCard(
            own: true,
            query: comment.body,
            time: DateTime.now().subtract(const Duration(minutes: 10)),
          ),
          SizedBox(
            width: 10,
          ),
          CBAvater(
              width: 35,
              height: 35,
              value: "V",
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: <Color>[
                  Color.fromARGB(255, 168, 45, 221),
                  Color.fromARGB(255, 255, 0, 123),
                ],
              )),
        ],
      ),
    );
  }

  _buildreplyMsg(CommentEntity comment) {
    final letter = getFirstLetter(widget.name);

    return Padding(
      padding: const EdgeInsets.only(top: 15, left: 15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CBAvater(
              width: 35,
              height: 35,
              value: letter,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: <Color>[
                  Color(0xff00f4ff),
                  Color.fromARGB(255, 136, 0, 255),
                ],
              )),
          SizedBox(
            width: 10,
          ),
          CBChatCard(
            own: false,
            query: comment.body,
            time: DateTime.now().subtract(const Duration(minutes: 10)),
          ),
        ],
      ),
    );
  }
}
