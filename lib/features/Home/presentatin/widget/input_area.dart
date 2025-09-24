import 'package:flutter/material.dart';
import 'package:aichatbot/Core/Utils/constants.dart';
import 'package:aichatbot/Core/Utils/size_confige.dart';
import 'package:aichatbot/Core/Utils/widgets/Customtextfeild.dart';

class InputArea extends StatelessWidget {
  final TextEditingController controller;
  final bool isLoading;
  final VoidCallback onSend;
  const InputArea({
    super.key,
    required this.controller,
    required this.isLoading,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(SizeConfig.defaultSize! * 1),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Kwhitecolor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: Kwhitecolor.withOpacity(0.1),
                  width: 2,
                ),
              ),
              child: Customtextfeild(controller: controller, onTap: onSend),
            ),
          ),
          SizedBox(width: SizeConfig.defaultSize! * 1),
          GestureDetector(
            onTap: isLoading ? null : onSend,
            child: Container(
              padding: EdgeInsets.all(SizeConfig.defaultSize! * 2),
              decoration: BoxDecoration(
                gradient: isLoading
                    ? LinearGradient(
                        colors: [
                          Kgreycolor.withOpacity(0.3),
                          Kgreycolor.withOpacity(0.2),
                        ],
                      )
                    : const LinearGradient(colors: [KBluecolor, Kpurplecolor]),
                shape: BoxShape.circle,
                boxShadow: isLoading
                    ? []
                    : [
                        BoxShadow(
                          color: KBluecolor.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
              ),
              child: Icon(
                isLoading ? Icons.hourglass_empty : Icons.send_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
