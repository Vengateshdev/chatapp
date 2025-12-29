import 'package:vengatchatapp/core/constant/textstyle.dart';
import 'package:vengatchatapp/core/utils/string_utils.dart';
import 'package:vengatchatapp/features/cb_home/domain/entity/commententity.dart';
import 'package:vengatchatapp/features/cb_home/presentation/widgets/cb_avatar.dart';
import 'package:flutter/material.dart';

class CBUserCard extends StatelessWidget {
  final CommentEntity model;
  final String lastSeen;
  const CBUserCard({
    super.key,
    required this.model,
    required this.lastSeen,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 25),
      child: Row(
        children: [
          _buildAvatar(),
          SizedBox(width: 10),
          _buildNamenStatus(context)
        ],
      ),
    );
  }

  _buildAvatar() {
    final letter = getFirstLetter(model.user.fullName);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        CBAvater(
            width: 50,
            height: 50,
            value: letter,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: <Color>[
                Color(0xff00f4ff),
                Color.fromARGB(255, 136, 0, 255),
              ],
            )),
        if (lastSeen == 'Active now')
          Positioned(
            bottom: -1,
            right: 2,
            child: Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white,
                  width: 2,
                ),
              ),
            ),
          ),
      ],
    );
  }

  _buildNamenStatus(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          model.user.fullName,
          style: cb14fw600(clr: Theme.of(context).colorScheme.onSurface),
        ),
        SizedBox(height: 4),
        Text(
          lastSeen == 'Active now' ? 'Online' : lastSeen,
          style: cb12fw400(
              clr: Theme.of(context).colorScheme.onSurface.withAlpha(150)),
        ),
      ],
    );
  }
}
