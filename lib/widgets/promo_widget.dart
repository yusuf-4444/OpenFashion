import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/widgets/custom_text_widget.dart';

class PromoWidget extends StatelessWidget {
  const PromoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Divider(),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 40),
          child: Row(
            children: [
              SvgPicture.asset("assets/icons/Voucher.svg"),
              Gap(20),
              CustomTextWidget(
                text: "Add promo code",
                color: Color(0xff333333),
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Divider(),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 40),
          child: Row(
            children: [
              SvgPicture.asset("assets/icons/Door to Door Delivery.svg"),
              Gap(20),
              CustomTextWidget(
                text: "Delivery",
                color: Color(0xff333333),
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
              Spacer(),
              CustomTextWidget(
                text: "FREE",
                color: Color(0xff555555),
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Divider(),
        ),
      ],
    );
  }
}
