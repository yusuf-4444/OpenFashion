import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/models/cloth_model.dart';
import 'package:open_fashion/widgets/custom_text_widget.dart';

class CustomCartItem extends StatefulWidget {
  const CustomCartItem({
    super.key,
    required this.model,
    required this.onChanged,
    required this.qty,
  });

  final ClothModel model;
  final Function(int) onChanged;
  final int qty;

  @override
  State<CustomCartItem> createState() => _CustomCartItemState();
}

class _CustomCartItemState extends State<CustomCartItem> {
  late int number;

  @override
  void initState() {
    number = 1;
    number = widget.qty;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(widget.model.image, height: 200),
        Gap(10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(10),
            SizedBox(
              child: CustomTextWidget(
                text: widget.model.title.toUpperCase(),
                letterSpacing: 4,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
            Gap(10),
            SizedBox(
              child: CustomTextWidget(
                fontWeight: FontWeight.w400,
                text: widget.model.subTitle,
                color: Color(0xff555555),
                overflow: TextOverflow.ellipsis,
                fontSize: 12,
              ),
            ),
            Gap(20),
            Row(
              children: [
                GestureDetector(
                  onTap: () {
                    if (number > 1) {
                      number--;
                      widget.onChanged(number);
                      setState(() {});
                    }
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.black26),
                    ),
                    child: SvgPicture.asset("assets/icons/Plus.svg"),
                  ),
                ),
                Gap(20),
                CustomTextWidget(
                  text: number.toString(),
                  fontWeight: FontWeight.bold,
                ),
                Gap(20),
                GestureDetector(
                  onTap: () {
                    number++;
                    widget.onChanged(number);
                    setState(() {});
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.black26),
                    ),
                    child: SvgPicture.asset("assets/icons/minus.svg"),
                  ),
                ),
              ],
            ),
            Gap(40),
            CustomTextWidget(
              text: "\$${widget.model.price}",
              color: Color(0xffDD8560),
              fontSize: 15,
            ),
          ],
        ),
      ],
    );
  }
}
