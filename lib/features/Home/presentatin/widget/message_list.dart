import 'package:flutter/material.dart';
import 'package:aichatbot/Core/Utils/size_confige.dart';
import 'package:aichatbot/features/Home/data/model/messagemodel.dart';
import 'package:aichatbot/features/Home/presentatin/widget/avatar.dart';
import 'package:aichatbot/features/Home/presentatin/widget/message_bubble.dart';
import 'package:aichatbot/features/Home/presentatin/widget/loading_widget.dart';

class MessageList extends StatelessWidget {
  final List<Message> messages;
  final bool isLoading;
  final ScrollController scroll;
  final AnimationController animCtrl;

  const MessageList({
    super.key,
    required this.messages,
    required this.isLoading,
    required this.scroll,
    required this.animCtrl,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: scroll,
      padding: EdgeInsets.symmetric(horizontal: SizeConfig.defaultSize! * 2),
      itemCount: messages.length + (isLoading ? 1 : 0),
      itemBuilder: (context, i) {
        if (i == messages.length && isLoading) {
          return Padding(
            padding: EdgeInsets.only(bottom: SizeConfig.defaultSize! * 2),
            child: Row(
              children: [
                const Avatar(isUser: false),
                SizedBox(width: SizeConfig.defaultSize! * 1),
                LoadingWidget(controller: animCtrl),
              ],
            ),
          );
        }
        return MessageBubble(msg: messages[i]);
      },
    );
  }
}
