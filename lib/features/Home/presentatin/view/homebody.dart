import 'package:aichatbot/Core/Service/Apiservice.dart';
import 'package:aichatbot/features/Home/presentatin/widget/scroll_helper.dart';
import 'package:flutter/material.dart';
import 'package:aichatbot/Core/Utils/constants.dart';
import 'package:aichatbot/features/Home/data/model/messagemodel.dart';
import 'package:aichatbot/features/Home/presentatin/widget/header.dart';
import 'package:aichatbot/features/Home/presentatin/widget/input_area.dart';
import 'package:aichatbot/features/Home/presentatin/widget/generateId.dart';
import 'package:aichatbot/features/Home/presentatin/widget/message_list.dart';
class Homebody extends StatefulWidget {
  const Homebody({super.key});
  @override
  State<Homebody> createState() => _HomebodyState();
}
class _HomebodyState extends State<Homebody> with TickerProviderStateMixin {
  final scroll = ScrollController();
  final msgCtrl = TextEditingController();
  final messages = <Message>[];
  final _chat = OpenRouterService();
  bool isLoading = false;
  late AnimationController animCtrl;
  @override
  void initState() {
    super.initState();
    animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    messages.add(
      Message(
        content: "Hello, I'm Your AI Assistant, How can I help you?",
        isUser: false,
        time: DateTime.now(),
        id: generateId(),
      ),
    );
  }
  Future<void> _handleSend() async {
    final text = msgCtrl.text.trim();
    if (text.isEmpty) return;
    msgCtrl.clear();
    setState(() {
      messages.add(
        Message(
          content: text,
          isUser: true,
          time: DateTime.now(),
          id: generateId(),
        ),
      );
      isLoading = true;
    });
    scrollBottom(scroll);
    try {
      final reply = await _chat.sendMessage(text);
      setState(
        () => messages.add(
          Message(
            content: reply,
            isUser: false,
            time: DateTime.now(),
            id: generateId(),
          ),
        ),
      );
    } catch (e) {
      setState(
        () => messages.add(
          Message(
            content: "Something went wrong:\n$e",
            isUser: false,
            time: DateTime.now(),
            id: generateId(),
          ),
        ),
      );
    } finally {
      setState(() => isLoading = false);
      scrollBottom(scroll);
    }
  }
  @override
  Widget build(BuildContext context) {
    isLoading ? animCtrl.repeat() : animCtrl.stop();
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [KMainColor, KMainColor2, KMainColor3],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            const HomeHeader(),
            Expanded(
              child: MessageList(
                messages: messages,
                isLoading: isLoading,
                scroll: scroll,
                animCtrl: animCtrl,
              ),
            ),
            InputArea(
              controller: msgCtrl,
              isLoading: isLoading,
              onSend: _handleSend,
            ),
          ],
        ),
      ),
    );
  }
}
