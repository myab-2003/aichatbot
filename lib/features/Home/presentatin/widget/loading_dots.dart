import 'dart:math';
import 'package:flutter/material.dart';
import 'package:aichatbot/Core/Utils/size_confige.dart';

class LoadingDot extends StatelessWidget {
  final int index;
  final AnimationController controller;
  const LoadingDot({super.key, required this.index, required this.controller});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, __) {
        return Container(
          height: SizeConfig.defaultSize! * 1.5,
          width: SizeConfig.defaultSize! * 1.5,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(
              0.3 + (sin(controller.value * 2 * pi + index * 0.5) * 0.3),
            ),
            borderRadius: BorderRadius.circular(4),
          ),
        );
      },
    );
  }
}
