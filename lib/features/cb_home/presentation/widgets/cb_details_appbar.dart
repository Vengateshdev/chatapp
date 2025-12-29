import 'package:vengatchatapp/core/constant/textstyle.dart';
import 'package:vengatchatapp/core/utils/string_utils.dart';
import 'package:vengatchatapp/features/cb_home/presentation/widgets/cb_avatar.dart';
import 'package:flutter/material.dart';

class CbDetailsAppbar extends StatelessWidget {
  final String name;
  final String lastSeen;
  const CbDetailsAppbar({
    super.key,
    required this.name,
    required this.lastSeen,
  });

  @override
  Widget build(BuildContext context) {
    final letter = getFirstLetter(name);

    return Padding(
      padding: const EdgeInsets.only(
        top: 25,
        bottom: 25,
      ),
      child: Row(
        children: [
          CBAvater(
              width: 45,
              height: 45,
              value: letter,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: <Color>[
                  Color(0xff00f4ff),
                  Color.fromARGB(255, 136, 0, 255),
                ],
              )),
          SizedBox(width: 10),
          _buildNamenStatus(context)
        ],
      ),
    );
  }

  _buildNamenStatus(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          name,
          style: cb14fw600(clr: Theme.of(context).colorScheme.onSurface),
        ),
        Text(
          lastSeen == 'Active now' ? "Online" : lastSeen,
          style: cb12fw400(clr: Theme.of(context).colorScheme.onSurface),
        ),
      ],
    );
  }
}
