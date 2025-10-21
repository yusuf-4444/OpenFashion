import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/models/cloth_model.dart';
import 'package:open_fashion/views/add_credit_card.dart';
import 'package:open_fashion/views/add_shipping_address_view.dart';
import 'package:open_fashion/widgets/custom_app_bar.dart';
import 'package:open_fashion/widgets/custom_button_widget.dart';
import 'package:open_fashion/widgets/custom_cart_item.dart';
import 'package:open_fashion/widgets/custom_text_widget.dart';
import 'package:open_fashion/widgets/title_of_page.dart';
import 'package:open_fashion/widgets/total_price_custom_widget.dart';

class PlaceOrderView extends StatefulWidget {
  const PlaceOrderView({
    super.key,
    required this.title,
    required this.subTitle,
    required this.count,
    required this.price,
    required this.image,
    required this.total,
    required this.model,
    required this.qty,
  });

  final String title;
  final String subTitle;
  final int count;
  final double total;
  final String image;
  final double price;
  final int qty;

  final ClothModel model;

  @override
  State<PlaceOrderView> createState() => _PlaceOrderViewState();
}

class _PlaceOrderViewState extends State<PlaceOrderView> {
  dynamic _savedData;
  dynamic _savedCard;

  void _openAddress(context) async {
    final addressData = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return AddShippingAddressView();
        },
      ),
    );
    _savedData = addressData;
    setState(() {});
  }

  void savedCard(context) async {
    final cardData = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return AddCreditCard();
        },
      ),
    );
    _savedCard = cardData;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    double total = widget.total;
    return Scaffold(
      appBar: CustomAppBar(backgroundColor: Colors.white),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TitleOfPage(),
                CustomTextWidget(
                  text: "Shipping Address".toUpperCase(),
                  color: Color(0xff888888),
                  letterSpacing: 2,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
                _savedData != null
                    ? Padding(
                        padding: const EdgeInsets.only(top: 5, left: 20),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return AddShippingAddressView(
                                    savedData: _savedData,
                                  );
                                },
                              ),
                            );
                          },
                          child: Row(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomTextWidget(
                                    text:
                                        "${_savedData["firstName"] + _savedData["lastName"]}",
                                    color: Color(0xff1A1A1A),
                                    fontSize: 18,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  CustomTextWidget(
                                    text: "${_savedData["address"]}",
                                    color: Color(0xff555555),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  CustomTextWidget(
                                    text: "${_savedData["city"]}",
                                    color: Color(0xff555555),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  CustomTextWidget(
                                    text: "${_savedData["phoneNumber"]}",
                                    color: Color(0xff555555),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ],
                              ),
                              Spacer(),
                              Icon(Icons.arrow_forward),
                            ],
                          ),
                        ),
                      )
                    : SizedBox.shrink(),
                Gap(10),
                _savedData != null
                    ? SizedBox.shrink()
                    : CustomField(
                        text: "Add shipping adress",
                        icon: Icons.add,
                        onTap: () {
                          _openAddress(context);
                        },
                      ),
                Gap(20),
                _savedCard != null
                    ? SizedBox.shrink()
                    : CustomTextWidget(
                        text: "Shipping Method".toUpperCase(),
                        color: Color(0xff888888),
                        letterSpacing: 2,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                Gap(10),
                _savedCard != null
                    ? SizedBox.shrink()
                    : CustomField(
                        text: "Pickup at store",
                        icon: Icons.arrow_downward_outlined,
                        isFree: true,
                      ),

                Gap(20),
                _savedCard != null
                    ? SizedBox.shrink()
                    : CustomTextWidget(
                        text: "Payment method".toUpperCase(),
                        color: Color(0xff888888),
                        letterSpacing: 2,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                Gap(10),
                _savedCard != null
                    ? CreditCard(
                        qty: widget.qty,
                        model: widget.model,
                        onChanged: (number) {
                          setState(() {});
                        },
                        cardData: _savedCard,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return AddCreditCard(savedData: _savedCard);
                              },
                            ),
                          );
                        },
                      )
                    : GestureDetector(
                        onTap: () {
                          savedCard(context);
                        },
                        child: CustomField(
                          text: "select payment method",
                          icon: Icons.arrow_downward_outlined,
                        ),
                      ),
                Gap(40),
                TotalPriceCustomWidget(model: widget.model, number: total),
              ],
            ),
          ),
          Gap(100),

          CustomButtonWidget(
            text: "Place order",
            onPressed: () {
              showDialog(
                barrierDismissible: false,
                context: context,
                builder: (context) {
                  return Dialog(
                    child: Container(
                      width: double.infinity,
                      height: 474.52,
                      decoration: BoxDecoration(color: Colors.white),
                      child: Column(
                        children: [
                          Gap(20),
                          CustomTextWidget(
                            text: "Payment success",
                            letterSpacing: 4,
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                          Gap(40),
                          SvgPicture.asset("assets/icons/success.svg"),
                          Gap(40),
                          CustomTextWidget(
                            text: "Your payment was success",
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                          Gap(10),
                          CustomTextWidget(
                            text: "Payment ID 15263541",
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff555555),
                          ),
                          Gap(20),
                          Image.asset(
                            "assets/icons/12.png",
                            color: Color.fromARGB(255, 8, 8, 8),
                            height: 10,
                          ),
                          Gap(20),
                          CustomTextWidget(
                            text: "Rate your purchase",
                            fontWeight: FontWeight.w400,
                            fontSize: 18,
                          ),
                          Gap(100),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                CustomButtonWidget(
                                  showIcon: false,
                                  text: "Submit",
                                  onPressed: () {
                                    Navigator.pop(context);
                                    Navigator.pop(context);
                                    Navigator.pop(context);
                                  },
                                ),
                                CustomButtonWidget(
                                  color: Colors.white,
                                  showIcon: false,
                                  text: "Back To Home",
                                  onPressed: () {
                                    Navigator.pop(context);
                                    Navigator.pop(context);
                                    Navigator.pop(context);
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class CreditCard extends StatelessWidget {
  const CreditCard({
    super.key,
    this.onTap,
    this.cardData,
    required this.model,
    required this.onChanged,
    required this.qty,
  });
  final void Function()? onTap;
  final dynamic cardData;
  final ClothModel model;
  final Function(int) onChanged;
  final int qty;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Divider(),
        Gap(10),
        GestureDetector(
          onTap: onTap,
          child: Row(
            children: [
              Image.asset("assets/icons/MasterCard.png", height: 32),
              Gap(10),
              CustomTextWidget(
                text:
                    "Master Card ending ••••${cardData['cardNumber']?.substring(cardData['cardNumber']?.length - 4)}",
                color: Color(0xff17181A),
                letterSpacing: 1,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
              Spacer(),
              SvgPicture.asset("assets/icons/Forward.svg"),
            ],
          ),
        ),
        Gap(10),
        Divider(),
        CustomCartItem(model: model, onChanged: onChanged, qty: qty),
      ],
    );
  }
}

class CustomField extends StatelessWidget {
  const CustomField({
    super.key,
    required this.text,
    required this.icon,
    this.isFree = false,
    this.onTap,
  });
  final String text;
  final IconData icon;
  final bool isFree;
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Color(0xffF9F9F9),
          borderRadius: BorderRadius.circular(100),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomTextWidget(
                text: text,
                color: Color(0xff555555),
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
              Spacer(),
              isFree
                  ? CustomTextWidget(
                      text: "FREE",
                      color: Color(0xff555555),
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    )
                  : SizedBox.shrink(),
              Gap(10),
              Icon(icon),
            ],
          ),
        ),
      ),
    );
  }
}
