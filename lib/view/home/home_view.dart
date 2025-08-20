import 'package:flutter/material.dart';
import 'package:groceryapp/common/color_extension.dart';
import 'package:groceryapp/common_widget/catagory_cell.dart';
import 'package:groceryapp/common_widget/product_cell.dart';
import 'package:groceryapp/common_widget/section_view.dart';
import 'package:groceryapp/view/home/product_details.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  TextEditingController txtSearch = TextEditingController();

  List exclusveOfferArr = [
    {
      "name": "Organic Bananas",
      "icon": "assets/img/banana.png",
      "qty": "7",
      "unit": "pcs",
      "price": "\$1.99",
    },

    {
      "name": "Red Apple",
      "icon": "assets/img/apple.png",
      "qty": "1",
      "unit": "Kg",
      "price": "\$1.99",
    },
  ];

  List BestSellerArr = [
    {
      "name": "Bell Pepper Red",
      "icon": "assets/img/bell_pepper_red.png",
      "qty": "1",
      "unit": "Kg",
      "price": "\$2.99",
    },

    {
      "name": "Ginger",
      "icon": "assets/img/ginger.png",
      "qty": "250",
      "unit": "gm",
      "price": "\$3.99",
    },
  ];

  List groceriesArr = [
    {
      "name": "Pulses",
      "icon": "assets/img/pulses.png",
      "color": Color(0xffF8A44C),
    },

    {"name": "Rice", "icon": "assets/img/rice.png", "color": Color(0xff53B175)},
  ];

  List listArr = [
    {
      "name": "Beef Bone",
      "icon": "assets/img/beef_bone.png",
      "qty": "1",
      "unit": "Kg",
      "price": "\$4.99",
    },
    {
      "name": "Broiler Chicken",
      "icon": "assets/img/broiler_chicken.png",
      "qty": "1",
      "unit": "Kg",
      "price": "\$4.99",
    },
  ];

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // CENTER ALIGN
            children: [
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [Image.asset("assets/img/color_logo.png", width: 25)],
              ),
              SizedBox(height: 4),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("assets/img/location.png", width: 16, height: 16),
                  SizedBox(width: 8),
                  Text(
                    "Dhaka, Banassre",
                    textAlign: TextAlign.start,
                    style: TextStyle(
                      color: TColor.darkGray,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  height: 52,
                  decoration: BoxDecoration(
                    color: Color(0xffF2F3F2),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  alignment: Alignment.center,
                  child: TextField(
                    controller: txtSearch,

                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.symmetric(vertical: 15),
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(13.0),
                        child: Image.asset(
                          "assets/img/search.png",
                          width: 20,
                          height: 20,
                        ),
                      ),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      hintText: "search store",
                      hintStyle: TextStyle(
                        color: TColor.secondaryText,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 15),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  width: double.maxFinite,
                  height: 115,
                  decoration: BoxDecoration(
                    color: Color(0xffF2F3F2),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  alignment: Alignment.center,
                  child: Image.asset(
                    "assets/img/banner_top.png",
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              SectionView(
                title: "Exclusive offer",
                padding: const EdgeInsets.symmetric(
                  vertical: 15,
                  horizontal: 20,
                ),
                onPressed: () {},
              ),

              SizedBox(
                height: 230,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  itemCount: exclusveOfferArr.length,
                  itemBuilder: (context, index) {
                    var pObj = exclusveOfferArr[index] as Map? ?? {};
                    return ProductCell(
                      pObj: pObj,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ProductDetails(),
                          ),
                        );
                      },
                      onCart: () {},
                    );
                  },
                ),
              ),

              SectionView(
                title: "Best Setting",
                padding: const EdgeInsets.symmetric(
                  vertical: 15,
                  horizontal: 20,
                ),
                onPressed: () {},
              ),

              SizedBox(
                height: 230,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  itemCount: BestSellerArr.length,
                  itemBuilder: (context, index) {
                    var pObj = BestSellerArr[index] as Map? ?? {};
                    return ProductCell(
                      pObj: pObj,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ProductDetails(),
                          ),
                        );
                      },
                      onCart: () {},
                    );
                  },
                ),
              ),

              SectionView(
                title: "Groceries",
                padding: const EdgeInsets.symmetric(
                  vertical: 15,
                  horizontal: 20,
                ),
                onPressed: () {},
              ),

              SizedBox(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  itemCount: groceriesArr.length,
                  itemBuilder: (context, index) {
                    var pObj = groceriesArr[index] as Map? ?? {};
                    return CatagoryCell(pObj: pObj, onPressed: () {});
                  },
                ),
              ),

              SizedBox(height: 15),

              SizedBox(
                height: 230,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  itemCount: listArr.length,
                  itemBuilder: (context, index) {
                    var pObj = listArr[index] as Map? ?? {};
                    return ProductCell(
                      pObj: pObj,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ProductDetails(),
                          ),
                        );
                      },
                      onCart: () {},
                    );
                  },
                ),
              ),
              SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}
