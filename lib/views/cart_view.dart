import 'package:flutter/material.dart';
import 'package:open_fashion/models/cloth_model.dart';
import 'package:open_fashion/widgets/custom_app_bar.dart';
import 'package:open_fashion/widgets/custom_cart_item.dart';
import 'package:open_fashion/widgets/title_of_page.dart';

class CartView extends StatefulWidget {
  const CartView({super.key, required this.model});

  final ClothModel model;

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {
  int number = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(backgroundColor: Colors.white),
      body: Column(
        children: [
          TitleOfPage(),
          CustomCartItem(model: widget.model),
        ],
      ),
    );
  }
}
