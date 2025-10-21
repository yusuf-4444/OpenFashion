import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class TitleOfPage extends StatelessWidget {
  const TitleOfPage({super.key, this.title = "Checkout"});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(30),
        Center(
          child: Text(
            title.toUpperCase(),
            style: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 18,
              letterSpacing: 4,
              fontFamily: GoogleFonts.tenorSans.toString(),
            ),
          ),
        ),
        Image.asset(
          "assets/icons/12.png",
          color: Color.fromARGB(255, 8, 8, 8),
          height: 10,
        ),
        Gap(20),
      ],
    );
  }
}
