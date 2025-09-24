import 'package:flutter/material.dart';
import 'package:aichatbot/Core/Utils/constants.dart';
import 'package:aichatbot/Core/Utils/size_confige.dart';

class Avatar extends StatelessWidget {
  final bool isUser;
  const Avatar({super.key, required this.isUser});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: SizeConfig.defaultSize! * 4,
      height: SizeConfig.defaultSize! * 4,
      decoration: BoxDecoration(
        gradient: isUser
            ? const LinearGradient(colors: [KBluecolor, Kpurplecolor])
            : const LinearGradient(colors: [Kgreencolor1, Kgreencolor2]),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Icon(
        isUser ? Icons.person : Icons.smart_toy,
        color: Kwhitecolor,
        size: 16,
      ),
    );
  }
}
