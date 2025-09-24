import 'package:flutter/material.dart';
import 'package:aichatbot/Core/Utils/constants.dart';
import 'package:aichatbot/Core/Utils/size_confige.dart';
import 'package:aichatbot/features/Home/presentatin/widget/loading_dots.dart';

class LoadingWidget extends StatelessWidget {
  final AnimationController controller;
  const LoadingWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(SizeConfig.defaultSize! * 4),
      decoration: BoxDecoration(
        color: Kwhitecolor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Kwhitecolor.withOpacity(0.1)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          LoadingDot(index: 0, controller: controller),
          SizedBox(width: SizeConfig.defaultSize! * 2),
          LoadingDot(index: 1, controller: controller),
          SizedBox(width: SizeConfig.defaultSize! * 2),
          LoadingDot(index: 2, controller: controller),
        ],
      ),
    );
  }
}
