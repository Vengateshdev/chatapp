import 'package:vengatchatapp/core/constant/textstyle.dart';
import 'package:vengatchatapp/core/utils/time_utils.dart';
import 'package:flutter/material.dart';

class CBChatCard extends StatelessWidget {
  final bool own;
  final String query;
  final DateTime time;
  const CBChatCard({
    super.key,
    required this.own,
    required this.query,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          own ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          margin: const EdgeInsets.symmetric(vertical: 4),
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.70,
          ),
          decoration: BoxDecoration(
              color: own
                  ? Theme.of(context).colorScheme.primary
                  : Theme.of(context).colorScheme.tertiary,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(15),
                  bottomLeft: Radius.circular(15),
                  bottomRight: Radius.circular(15),
                  topRight: Radius.circular(2))),
          child: Text(
            query,
            style: cb14fw600(
                clr: own
                    ? Theme.of(context).colorScheme.onPrimary
                    : Theme.of(context).colorScheme.onSurface),
          ),
        ),
        Text(
          formatChatTime(time),
          style: cb12fw400(clr: Theme.of(context).colorScheme.onSurface),
        )
      ],
    );
  }
}
