import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';
import 'package:open_fashion/models/also_like_model.dart';
import 'package:open_fashion/models/cloth_model.dart';
import 'package:open_fashion/views/cart_view.dart';
import 'package:open_fashion/widgets/custom_app_bar.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff111111),
      appBar: CustomAppBar(backgroundColor: Color(0xff111111)),

      body: SingleChildScrollView(
        child: Stack(
          children: [
            Positioned(
              top: 20,
              left: 0,
              right: 0,
              child: Image.asset(
                "assets/designs/10.png",
                height: 125.28,
                width: 173.66,
              ),
            ),
            Positioned(
              top: 50,
              left: 35,
              right: 0,
              child: Image.asset("assets/designs/October.png", height: 35),
            ),
            Positioned(
              top: 100,
              left: 30,
              right: 0,
              child: Image.asset(
                "assets/designs/Collection.png",
                height: 10,
                color: Color(0xffFCFCFC),
              ),
            ),

            Center(
              child: Column(
                children: [
                  Gap(130),
                  Image.asset(
                    "assets/models/model2.jpg",
                    width: 343,
                    height: 460.62,
                  ),
                  Gap(30),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 35),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        childAspectRatio: 0.5,
                      ),
                      itemCount: ClothModel.cloth.length,
                      itemBuilder: (context, index) {
                        final item = ClothModel.cloth[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return CartView(model: item);
                                },
                              ),
                            );
                          },
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Image.asset(item.image),
                              Text(
                                item.title,
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                  color: Color(0xffFCFCFC),
                                  fontFamily: GoogleFonts.tenorSans.toString(),
                                ),
                              ),
                              Text(
                                item.subTitle,
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                  color: Color.fromARGB(255, 83, 82, 82),
                                  fontFamily: GoogleFonts.tenorSans.toString(),
                                ),
                              ),
                              Text(
                                "\$${item.price}",
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                  color: Color(0xffDD8560),
                                  fontFamily: GoogleFonts.tenorSans.toString(),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  Gap(20),
                  Text(
                    "You may also like".toUpperCase(),
                    style: TextStyle(
                      letterSpacing: 4,
                      fontWeight: FontWeight.w400,
                      fontSize: 18,
                      color: Color(0xffFCFCFC),
                    ),
                  ),
                  Gap(5),
                  Image.asset(
                    "assets/icons/12.png",
                    height: 11,
                    width: 126.96,
                    color: Color(0xffFCFCFC),
                  ),

                  SizedBox(
                    height: 500,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: AlsoLikeModel.model.length,
                      itemBuilder: (context, index) {
                        final model = AlsoLikeModel.model[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Image.asset(model.image, height: 400, width: 254),
                              Text(
                                model.title.toUpperCase(),
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 13,
                                  letterSpacing: 2,
                                  color: Color(0xffFCFCFC),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  Container(
                    decoration: BoxDecoration(color: Color(0xffFFFFFF)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Gap(20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Ionicons.logo_twitter, size: 30),
                            Gap(30),
                            Icon(Ionicons.logo_instagram, size: 30),
                            Gap(30),
                            Icon(Ionicons.logo_facebook, size: 30),
                          ],
                        ),
                        Gap(20),
                        Image.asset(
                          "assets/icons/12.png",
                          color: Color.fromARGB(255, 8, 8, 8),
                          height: 10,
                        ),
                        Gap(30),
                        Text(
                          "support@openui.design",
                          style: TextStyle(
                            color: Color(0xff333333),
                            fontWeight: FontWeight.w400,
                            fontSize: 16,
                          ),
                        ),
                        Gap(5),
                        Text(
                          "+60 825 876",
                          style: TextStyle(
                            color: Color(0xff333333),
                            fontWeight: FontWeight.w400,
                            fontSize: 16,
                          ),
                        ),
                        Gap(5),
                        Text(
                          "08:00 - 22:00 - Everyday",
                          style: TextStyle(
                            color: Color(0xff333333),
                            fontWeight: FontWeight.w400,
                            fontSize: 16,
                          ),
                        ),
                        Gap(20),
                        Image.asset(
                          "assets/icons/12.png",
                          color: Color.fromARGB(255, 8, 8, 8),
                          height: 10,
                        ),
                        Gap(30),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "About",
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                                color: Color(0xff000000),
                              ),
                            ),
                            Gap(40),
                            Text(
                              "Contact",
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                                color: Color(0xff000000),
                              ),
                            ),
                            Gap(40),
                            Text(
                              "Blog",
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                                color: Color(0xff000000),
                              ),
                            ),
                          ],
                        ),
                        Gap(20),
                      ],
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(color: Colors.grey.shade300),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Text(
                          "Copyright© OpenUI All Rights Reserved.",
                          style: TextStyle(
                            color: Color(0xff555555),
                            fontWeight: FontWeight.w400,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
