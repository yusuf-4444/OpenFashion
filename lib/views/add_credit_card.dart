import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/widgets/custom_app_bar.dart';
import 'package:open_fashion/widgets/custom_button_widget.dart';
import 'package:open_fashion/widgets/title_of_page.dart';

class AddCreditCard extends StatefulWidget {
  const AddCreditCard({super.key, this.savedData});

  final dynamic savedData;

  @override
  State<AddCreditCard> createState() => _AddCreditCardState();
}

class _AddCreditCardState extends State<AddCreditCard> {
  GlobalKey<FormState> globalKey = GlobalKey();

  String cardNumber = "";
  String expiryDate = "";
  String cardHolderName = "";
  String cvvCode = "";
  bool isShow = false;
  @override
  void initState() {
    if (widget.savedData != null) {
      cardNumber = widget.savedData["cardNumber"];
      expiryDate = widget.savedData["expiryDate"];
      cardHolderName = widget.savedData["cardHolder"];
      cvvCode = widget.savedData["cvv"];
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: CustomAppBar(backgroundColor: Colors.white),
        body: SingleChildScrollView(
          child: Column(
            children: [
              TitleOfPage(title: "Payment method"),
              CreditCardWidget(
                cardBgColor: Colors.black,
                cardNumber: cardNumber,
                expiryDate: expiryDate,
                cardHolderName: cardHolderName,
                cvvCode: cvvCode,
                showBackView: isShow,
                onCreditCardWidgetChange: (v) {},
                isHolderNameVisible: true,
              ),
              CreditCardForm(
                cardNumber: cardNumber,
                expiryDate: expiryDate,
                cardHolderName: cardHolderName,
                cvvCode: cvvCode,
                onCreditCardModelChange: onCreditCardChanged,
                formKey: globalKey,
              ),
              Gap(20),
              CustomButtonWidget(
                text: "Add Card",
                onPressed: () {
                  if (globalKey.currentState!.validate()) {
                    final data = {
                      "cardNumber": cardNumber,
                      "expiryDate": expiryDate,
                      "cvv": cvvCode,
                      "cardHolder": cardHolderName,
                    };
                    Navigator.pop(context, data);
                  }
                },
                showIcon: false,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void onCreditCardChanged(CreditCardModel model) {
    setState(() {
      cardNumber = model.cardNumber;
      expiryDate = model.expiryDate;
      cardHolderName = model.cardHolderName;
      cvvCode = model.cvvCode;
      isShow = model.isCvvFocused;
    });
  }
}
