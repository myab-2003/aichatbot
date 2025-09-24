import 'package:flutter/material.dart';
import 'package:aichatbot/Core/Utils/constants.dart';
import 'package:aichatbot/Core/Utils/size_confige.dart';
import 'package:aichatbot/Core/Utils/styles.dart';
import 'package:aichatbot/Core/Utils/widgets/text.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(SizeConfig.defaultSize! * 2),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(SizeConfig.defaultSize! * 2),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [KBluecolor, Kpurplecolor],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: KBluecolor.withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(
              Icons.smart_toy_rounded,
              color: Colors.white,
              size: 24,
            ),
          ),
          SizedBox(width: SizeConfig.defaultSize! * 1),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(title: 'AI Assistant', style: Styles.textStyle19),
                CustomText(title: 'Ask anything', style: Styles.textStyle18),
              ],
            ),
          ),
          SizedBox(width: SizeConfig.defaultSize! * 2),
          Container(
            padding: EdgeInsets.all(SizeConfig.defaultSize! * 1),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Kwhitecolor.withOpacity(0.1),
            ),
            child: const Icon(Icons.more_vert, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
