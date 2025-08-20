import 'package:flutter/material.dart';
import 'package:groceryapp/common/color_extension.dart';
import 'package:groceryapp/common_widget/product_cell.dart';

class ExploreDetailView extends StatefulWidget {
  final Map eObj;
  const ExploreDetailView({super.key, required this.eObj});

  @override
  State<ExploreDetailView> createState() => _ExploreDetailViewState();
}

class _ExploreDetailViewState extends State<ExploreDetailView> {
  List listArr = [
    {
      "name": "Diet Coke",
      "icon": "assets/img/diet_coke.png",
      "qty": "335",
      "unit": "ml",
      "price": "\$1.99",
    },

    {
      "name": "Sprite Can",
      "icon": "assets/img/sprite_can.png",
      "qty": "325",
      "unit": "ml",
      "price": "\$1.49",
    },
    {
      "name": "Apple & Grapes Juice",
      "icon": "assets/img/juice_apple_grapes.png",
      "qty": "2",
      "unit": "L",
      "price": "\$15.49",
    },
    {
      "name": "Orange Juice",
      "icon": "assets/img/orange_juice.png",
      "qty": "2",
      "unit": "L",
      "price": "\$1.99",
    },
    {
      "name": "Coca Cola Can",
      "icon": "assets/img/coca_cola_can.png",
      "qty": "325",
      "unit": "ml",
      "price": "\$4.49",
    },
    {
      "name": "Pepsi Can",
      "icon": "assets/img/pepsi_can.png",
      "qty": "325",
      "unit": "ml",
      "price": "\$4.49",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Image.asset("assets/img/back.png", width: 20, height: 20),
        ),

        actions: [
          IconButton(
            onPressed: () {},
            icon: Image.asset(
              "assets/img/filter_ic.png",
              width: 20,
              height: 20,
            ),
          ),
        ],
        title: Text(
          widget.eObj["name"].toString(),
          textAlign: TextAlign.start,
          style: TextStyle(
            color: TColor.darkGray,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.75,
          crossAxisSpacing: 8,
          mainAxisSpacing: 15,
        ),
        itemCount: listArr.length,
        itemBuilder: ((context, index) {
          var pObj = listArr[index] as Map? ?? {};
          return ProductCell(
            pObj: pObj,
            margin: 0,
            weight: double.maxFinite,
            onPressed: () {},
            onCart: () {},
          );
        }),
      ),
    );
  }
}
