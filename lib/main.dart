import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:open_fashion/views/home_view.dart';

void main() {
  runApp(OpenFashion());
}

class OpenFashion extends StatelessWidget {
  const OpenFashion({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeView(),
      theme: ThemeData(
        fontFamily: GoogleFonts.tenorSans.toString(),
        scaffoldBackgroundColor: Colors.white,
      ),
    );
  }
}
