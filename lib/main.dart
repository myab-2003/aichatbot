import 'package:aichatbot/Core/Utils/app_theme.dart';
import 'package:aichatbot/Core/Utils/size_confige.dart';
import 'package:aichatbot/features/Home/presentatin/homeview.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const Homeview(),
    );
  }
}
