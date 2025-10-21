import 'package:flutter/cupertino.dart';
import 'package:open_fashion/models/cloth_model.dart';
import 'package:open_fashion/widgets/custom_text_widget.dart';

class TotalPriceCustomWidget extends StatefulWidget {
  const TotalPriceCustomWidget({
    super.key,
    required this.model,
    required this.number,
  });

  final ClothModel model;
  final double number;

  @override
  State<TotalPriceCustomWidget> createState() => _TotalPriceCustomWidgetState();
}

class _TotalPriceCustomWidgetState extends State<TotalPriceCustomWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomTextWidget(
            text: "Est. Total",
            fontWeight: FontWeight.w400,
            fontSize: 14,
            letterSpacing: 3,
          ),
          CustomTextWidget(
            text: "\$${widget.number}",
            color: Color(0xffDD8560),
            fontWeight: FontWeight.w400,
            fontSize: 14,
            letterSpacing: 3,
          ),
        ],
      ),
    );
  }
}
