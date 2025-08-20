import 'package:flutter/material.dart';
import 'package:groceryapp/common/color_extension.dart';
import 'package:groceryapp/common_widget/product_cell.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  TextEditingController txtSearch = TextEditingController();
  List searchArr = [
    {
      "name": "Egg Chicken Red",
      "icon": "assets/img/egg_chicken_red.png",
      "qty": "4",
      "unit": "pcs, Price",
      "price": "\$1.99",
    },

    {
      "name": "Egg Chicken White",
      "icon": "assets/img/egg_chicken_white.png",
      "qty": "2",
      "unit": "Pcs, Price",
      "price": "\$1.49",
    },
    {
      "name": "Egg Pasta",
      "icon": "assets/img/egg_pasta.png",
      "qty": "1",
      "unit": "Kg",
      "price": "\$3.49",
    },
    {
      "name": "Egg Noodles",
      "icon": "assets/img/egg_noodles.png",
      "qty": "1",
      "unit": "Kg",
      "price": "\$6.99",
    },
    {
      "name": "Mayonnais Eggless",
      "icon": "assets/img/mayonnais.png",
      "qty": "325",
      "unit": "ml",
      "price": "\$2.49",
    },
    {
      "name": "Egg noodles",
      "icon": "assets/img/egg_noodles_new.png",
      "qty": "2",
      "unit": "Kg",
      "price": "\$9.49",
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
          "Search",
          textAlign: TextAlign.start,
          style: TextStyle(
            color: TColor.darkGray,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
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
                  contentPadding: const EdgeInsets.symmetric(vertical: 15),
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(13.0),
                    child: Image.asset(
                      "assets/img/search.png",
                      width: 20,
                      height: 20,
                    ),
                  ),
                  suffixIcon: IconButton(
                    onPressed: () {
                      txtSearch.text = "";
                      FocusScope.of(context).requestFocus(FocusNode());
                      setState(() {});
                    },
                    icon: Padding(
                      padding: const EdgeInsets.all(13.0),
                      child: Image.asset(
                        "assets/img/t_cross.png",
                        width: 20,
                        height: 20,
                      ),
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

          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 8,
                mainAxisSpacing: 15,
              ),
              itemCount: searchArr.length,
              itemBuilder: ((context, index) {
                var pObj = searchArr[index] as Map? ?? {};
                return ProductCell(
                  pObj: pObj,
                  margin: 0,
                  weight: double.maxFinite,
                  onPressed: () {},
                  onCart: () {},
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
