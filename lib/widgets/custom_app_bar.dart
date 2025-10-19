import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key, this.backgroundColor = Colors.black26});
  final Color? backgroundColor;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: backgroundColor,
        leading: SvgPicture.asset(
          "assets/icons/Menu.svg",
          color: backgroundColor == Colors.white
              ? Color(0xff111111)
              : Colors.white,
        ),
        leadingWidth: 25,
        title: SvgPicture.asset(
          "assets/icons/Logo.svg",
          color: backgroundColor == Colors.white
              ? Color(0xff111111)
              : Colors.white,
        ),
        centerTitle: true,
        actions: [
          SvgPicture.asset(
            "assets/icons/Search.svg",
            color: backgroundColor == Colors.white
                ? Color(0xff111111)
                : Colors.white,
          ),
          Gap(20),
          SvgPicture.asset(
            "assets/icons/shopping bag.svg",
            color: backgroundColor == Colors.white
                ? Color(0xff111111)
                : Colors.white,
          ),
          Gap(10),
        ],
      ),
    );
  }
}
