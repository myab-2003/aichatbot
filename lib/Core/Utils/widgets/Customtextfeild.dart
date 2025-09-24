import 'package:aichatbot/Core/Utils/constants.dart';
import 'package:aichatbot/Core/Utils/size_confige.dart';
import 'package:flutter/material.dart';

class Customtextfeild extends StatelessWidget {
  const Customtextfeild({
    super.key,
    required this.controller,
    required this.onTap,
  });

  final VoidCallback onTap;
  final controller;
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onTap: onTap,
      maxLines: null,
      cursorColor: Kgreycolor,
      style: const TextStyle(color: KAtractivecolor),
      decoration: InputDecoration(
        hintText: 'Type your message  . . . . .',
        hintStyle: const TextStyle(color: KAtractivecolor),
        border: InputBorder.none,
        contentPadding: EdgeInsets.symmetric(
          horizontal: SizeConfig.defaultSize! * 2,
          vertical: SizeConfig.defaultSize! * 2,
        ),
      ),
    );
  }
}
