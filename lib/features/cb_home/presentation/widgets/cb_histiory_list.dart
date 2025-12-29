import 'package:vengatchatapp/core/constant/textstyle.dart';
import 'package:vengatchatapp/core/utils/string_utils.dart';
import 'package:vengatchatapp/features/cb_home/domain/entity/commententity.dart';
import 'package:vengatchatapp/features/cb_home/presentation/widgets/cb_avatar.dart';
import 'package:flutter/material.dart';

class CBUserHistoryCard extends StatelessWidget {
  final CommentEntity model;
  final String lastSeen;
  const CBUserHistoryCard(
      {super.key, required, required this.model, required this.lastSeen});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 25),
      child: Row(
        children: [
          _buildAvatar(context),
          SizedBox(width: 10),
          _buildNamenStatus(context)
        ],
      ),
    );
  }

  _buildAvatar(BuildContext context) {
    final letter = getFirstLetter(model.user.fullName);

    return CBAvater(
        width: 50,
        height: 50,
        value: letter,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            Theme.of(context).colorScheme.secondary,
            Theme.of(context).colorScheme.secondary
          ],
        ));
  }

  _buildNamenStatus(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [_buildNameCardlastseen(context), _buildLastMessage(context)],
    );
  }

  _buildNameCardlastseen(BuildContext context) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width / 1.4,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            model.user.fullName,
            style: cb14fw600(clr: Theme.of(context).colorScheme.onSurface),
          ),
          Text(
            lastSeen == 'Active now' ? 'Online' : lastSeen,
            style: cb12fw600(
                clr: Theme.of(context).colorScheme.onSurface.withAlpha(160)),
          ),
        ],
      ),
    );
  }

  _buildLastMessage(BuildContext context) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width / 1.4,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            model.body,
            style: cb12fw600(
                clr: Theme.of(context).colorScheme.onSurface.withAlpha(150)),
          ),
          if (lastSeen == 'Active now' || lastSeen == '20 mins ago')
            _buildNewMessage(context)
        ],
      ),
    );
  }

  _buildNewMessage(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary, shape: BoxShape.circle),
      child: Text(
        "1",
        style: cb12fw400(clr: Theme.of(context).colorScheme.surface),
      ),
    );
  }
}
