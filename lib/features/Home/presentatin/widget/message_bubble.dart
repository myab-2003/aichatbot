import 'package:flutter/material.dart';
import 'package:aichatbot/Core/Utils/constants.dart';
import 'package:aichatbot/Core/Utils/size_confige.dart';
import 'package:aichatbot/Core/Utils/styles.dart';
import 'package:aichatbot/Core/Utils/widgets/text.dart';
import 'package:aichatbot/features/Home/data/model/messagemodel.dart';
import 'package:gpt_markdown/gpt_markdown.dart';
import 'avatar.dart';
class MessageBubble extends StatelessWidget {
  final Message msg;
  const MessageBubble({super.key, required this.msg});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: SizeConfig.defaultSize! * 2),
      child: Row(
        mainAxisAlignment: msg.isUser
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!msg.isUser) const Avatar(isUser: false),
          SizedBox(width: SizeConfig.defaultSize! * 1),
          Flexible(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.75,
              ),
              padding: EdgeInsets.all(SizeConfig.defaultSize! * 2),
              decoration: BoxDecoration(
                gradient: msg.isUser
                    ? const LinearGradient(colors: [KBluecolor, Kpurplecolor])
                    : LinearGradient(
                        colors: [
                          Kwhitecolor.withOpacity(0.1),
                          Kwhitecolor.withOpacity(0.05),
                        ],
                      ),
                borderRadius: BorderRadius.circular(20),
                border: msg.isUser
                    ? null
                    : Border.all(color: Kwhitecolor.withOpacity(0.3), width: 1),
                boxShadow: [
                  BoxShadow(
                    color: msg.isUser
                        ? KBluecolor.withOpacity(0.3)
                        : KbackColor.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: msg.isUser
                  ? CustomText(title: msg.content, style: Styles.textStyle14)
                  : GptMarkdown(msg.content, style: Styles.textStyle14),
            ),
          ),
          SizedBox(width: SizeConfig.defaultSize! * 2),
          if (msg.isUser) const Avatar(isUser: true),
        ],
      ),
    );
  }
}
