import 'package:flutter/material.dart';
import 'package:flutter_memer/theme/themedata.dart';
import 'package:flutter_memer/views/home_view.dart';
import 'package:google_fonts/google_fonts.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Memer App",
      // 👇 Connect your color schemes here
      theme: ThemeData(
        colorScheme: Mytheme.lightScheme(),
        useMaterial3: true,
        fontFamily: GoogleFonts.dmSans().fontFamily,
      ),

      darkTheme: ThemeData(
        colorScheme: Mytheme.darkScheme(),
        useMaterial3: true,
        fontFamily: GoogleFonts.dmSans().fontFamily,
      ),
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,

      home: HomeView(),
    );
  }
}
