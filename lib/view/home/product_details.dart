import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:groceryapp/common/color_extension.dart';
import 'package:groceryapp/common_widget/round_button.dart';

class ProductDetails extends StatefulWidget {
  const ProductDetails({super.key});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // CENTER ALIGN
          children: [
            Stack(
              alignment: Alignment.topCenter,
              children: [
                Container(
                  width: double.maxFinite,
                  height: media.width * 0.8,
                  decoration: BoxDecoration(
                    color: Color(0xffF2F3F2),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  alignment: Alignment.center,
                  child: Image.asset(
                    "assets/img/apple.png",
                    width: media.width * 0.8,
                  ),
                ),

                SafeArea(
                  child: AppBar(
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    leading: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Image.asset(
                        "assets/img/back.png",
                        width: 20,
                        height: 20,
                      ),
                    ),

                    actions: [
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: Image.asset(
                          "assets/img/share_icon.png",
                          width: 20,
                          height: 20,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "Natural Red Apple",
                          textAlign: TextAlign.start,
                          style: TextStyle(
                            color: TColor.primaryText,
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Image.asset(
                          "assets/img/fav_tab.png",
                          width: 23,
                          height: 23,
                        ),
                      ),
                    ],
                  ),

                  Text(
                    "1kg, price",
                    textAlign: TextAlign.start,
                    style: TextStyle(
                      color: TColor.secondaryText,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  SizedBox(height: 15),

                  Row(
                    children: [
                      InkWell(
                        onTap: () {},
                        child: Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Image.asset(
                            "assets/img/subtract.png",
                            width: 20,
                            height: 20,
                          ),
                        ),
                      ),
                      Container(
                        width: 45,
                        height: 45,

                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(
                            // ignore: deprecated_member_use
                            color: TColor.placeholder.withOpacity(0.5),
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          "1",
                          textAlign: TextAlign.start,
                          style: TextStyle(
                            color: TColor.primaryText,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      InkWell(
                        onTap: () {},
                        child: Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Image.asset(
                            "assets/img/add_green.png",
                            width: 20,
                            height: 20,
                          ),
                        ),
                      ),

                      Spacer(),
                      Text(
                        "\$4.99 ",
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          color: TColor.primaryText,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 15),
                  Divider(color: Colors.black26, height: 2),

                  SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "Product Details",
                          textAlign: TextAlign.start,
                          style: TextStyle(
                            color: TColor.primaryText,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Image.asset(
                          "assets/img/details_open.png",
                          width: 15,
                          height: 15,
                        ),
                      ),
                    ],
                  ),

                  Text(
                    "Apples are nutritious. Apples may be good for weight loss. apples may be good for your heart. As part of a healtful and varied diet.",
                    textAlign: TextAlign.start,
                    style: TextStyle(
                      color: TColor.secondaryText,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  SizedBox(height: 15),
                  Divider(color: Colors.black26, height: 2),

                  SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "Nutrition",
                          textAlign: TextAlign.start,
                          style: TextStyle(
                            color: TColor.primaryText,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 4,
                          horizontal: 8,
                        ),

                        decoration: BoxDecoration(
                          // ignore: deprecated_member_use
                          color: TColor.placeholder.withOpacity(0.5),

                          borderRadius: BorderRadius.circular(5),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          "100gr",
                          textAlign: TextAlign.start,
                          style: TextStyle(
                            color: TColor.secondaryText,
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Image.asset(
                          "assets/img/next.png",
                          width: 15,
                          height: 15,
                          color: TColor.primaryText,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 15),
                  Divider(color: Colors.black26, height: 2),

                  SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "Review",
                          textAlign: TextAlign.start,
                          style: TextStyle(
                            color: TColor.primaryText,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      IgnorePointer(
                        ignoring: true,
                        child: RatingBar.builder(
                          initialRating: 5,
                          minRating: 1,
                          direction: Axis.horizontal,
                          allowHalfRating: true,
                          itemCount: 5,
                          itemSize: 15,
                          itemPadding: EdgeInsets.symmetric(horizontal: 1.0),
                          itemBuilder:
                              (context, _) =>
                                  Icon(Icons.star, color: Color(0xffF3603F)),
                          onRatingUpdate: (rating) {
                            print(rating);
                          },
                        ),
                      ),

                      IconButton(
                        onPressed: () {},
                        icon: Image.asset(
                          "assets/img/next.png",
                          width: 15,
                          height: 15,
                          color: TColor.primaryText,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),

                  RoundButton(title: "Add to Basket", onPressed: () {}),
                ],
              ),
            ),

            // Text(
            //   "Loging",
            //   textAlign: TextAlign.start,
            //   style: TextStyle(
            //     color: TColor.primaryText,
            //     fontSize: 30,
            //     fontWeight: FontWeight.w600,
            //   ),
            // ),

            // SizedBox(height: media.width * 0.03),

            // Text(
            //   "Enter your emails and password",

            //   style: TextStyle(
            //     color: TColor.secondaryText,
            //     fontSize: 16,
            //     fontWeight: FontWeight.w500,
            //   ),
            // ),
            // SizedBox(height: media.width * 0.1),
          ],
        ),
      ),
    );
  }
}
