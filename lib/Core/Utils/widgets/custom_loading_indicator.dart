import 'package:aichatbot/Core/Utils/constants.dart';
import 'package:aichatbot/Core/Utils/size_confige.dart';
import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class CustomLoadingIndicator extends StatelessWidget {
  const CustomLoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding( 
      padding: EdgeInsets.only(top: SizeConfig.defaultSize! * 30),
      child: Center(
        child: LoadingAnimationWidget.inkDrop(
          color: Kgreycolor,
          size: 40,
        ),
      ),
    );
  }
}
