import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/models/cloth_model.dart';
import 'package:open_fashion/views/place_order_view.dart';
import 'package:open_fashion/widgets/custom_app_bar.dart';
import 'package:open_fashion/widgets/custom_button_widget.dart';
import 'package:open_fashion/widgets/custom_cart_item.dart';
import 'package:open_fashion/widgets/promo_widget.dart';
import 'package:open_fashion/widgets/title_of_page.dart';
import 'package:open_fashion/widgets/total_price_custom_widget.dart';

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
      body: ListView(
        children: [
          TitleOfPage(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: CustomCartItem(
              qty: number,
              model: widget.model,
              onChanged: (value) {
                number = value;
                setState(() {});
              },
            ),
          ),
          PromoWidget(),
          Gap(50),
          TotalPriceCustomWidget(
            model: widget.model,
            number: widget.model.price * number,
          ),
          Gap(30),
          CustomButtonWidget(
            text: "checkout",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return PlaceOrderView(
                      qty: number,
                      title: widget.model.title,
                      subTitle: widget.model.subTitle,
                      count: number,
                      total: widget.model.price * number,
                      price: widget.model.price,
                      image: widget.model.image,
                      model: widget.model,
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
