import 'package:vengatchatapp/core/constant/textstyle.dart';
import 'package:flutter/material.dart';

class CBTopUserChat extends StatelessWidget {
  final bool userlist;
  final Function() oncilck;
  const CBTopUserChat({
    super.key,
    required this.userlist,
    required this.oncilck,
  });

  @override
  Widget build(BuildContext context) {
    return _buildCbSelect(context);
  }

  Widget _buildCbSelect(BuildContext context) {
    return Center(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 5, horizontal: 5),
        decoration: BoxDecoration(
            // color: Theme.of(context).colorScheme.secondaryContainer
            color: Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(100)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildSelectCard(context, "Users", userlist),
            SizedBox(width: 20),
            _buildSelectCard(context, "Chat History", !userlist),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectCard(BuildContext context, String value, bool active) {
    return GestureDetector(
      onTap: () {
        oncilck();
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 30),
        decoration: BoxDecoration(
            color: active
                ? Theme.of(context).colorScheme.surface
                : Colors.transparent,
            borderRadius: BorderRadius.circular(100)),
        child: Text(
          value,
          style: cb16fw600(
              clr: active
                  ? Theme.of(context).colorScheme.onSurface
                  : Theme.of(context).colorScheme.onSurface.withAlpha(150)),
        ),
      ),
    );
  }
}
