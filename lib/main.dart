import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'splash_screen_ui.dart';

void main() {
  runApp(const FlutterCakeShopApp());
}
class FlutterCakeShopApp extends StatelessWidget {
  const FlutterCakeShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'สายด่วนกินเค้ก',
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFFE60000),
        fontFamily: GoogleFonts.kanit().fontFamily,
      ),
      home: const SplashScreenUI(),
    );
  }
}