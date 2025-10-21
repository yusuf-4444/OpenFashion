import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/widgets/custom_text_widget.dart';

class CustomButtonWidget extends StatelessWidget {
  const CustomButtonWidget({
    super.key,
    required this.text,
    required this.onPressed,
    this.showIcon = true,
    this.color = Colors.black,
  });

  final String text;
  final void Function()? onPressed;
  final bool showIcon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color,
        border: Border.all(color: Colors.black),
      ),
      child: TextButton(
        style: TextButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(0),
          ),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            showIcon
                ? SvgPicture.asset("assets/icons/shopping bag (1).svg")
                : SizedBox.shrink(),
            Gap(5),
            CustomTextWidget(
              text: text.toUpperCase(),
              fontWeight: FontWeight.w400,
              fontSize: 16,
              letterSpacing: 1,
              color: color == Colors.black ? Color(0xffFCFCFC) : Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}
