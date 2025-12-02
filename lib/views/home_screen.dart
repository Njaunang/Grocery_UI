import 'package:flutter/material.dart';
import 'package:grocery/models/products.dart';
import 'package:grocery/utils/constant.dart';
import 'package:grocery/views/product_detail_screen.dart';
import 'package:grocery/widgets/product_items.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String categories = "ALL";
  List<Grocery> grocery = groceryItems;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              headerParts(),
              SizedBox(height: 30),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 65,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: backgroundColor,
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Center(
                          child: TextField(
                            onChanged: (value) {
                              setState(() {
                                grocery =
                                    groceryItems
                                        .where(
                                          (element) => element.name
                                              .toLowerCase()
                                              .contains(value.toLowerCase()),
                                        )
                                        .toList();
                              });
                            },
                            decoration: InputDecoration(
                              prefixIcon: Icon(
                                Icons.search,
                                color: Colors.grey,
                              ),
                              hintText: "Search Grocery",
                              hintStyle: TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.green),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              border: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.grey),
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 20),
                    Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: Colors.green[50],
                          ),
                          padding: EdgeInsets.all(6),
                          child: Center(
                            child: IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.tune,
                                size: 20,
                                color: Colors.green,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 1,
                          right: 1,
                          child: Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              // For Gategories Selections
              categoryItems(),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: List.generate(
                      grocery.length,
                      (index) => GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (_) => ProductDetailScreen(
                                    product: grocery[index],
                                  ),
                            ),
                          );
                        },
                        child: Padding(
                          padding: EdgeInsets.only(left: 20),
                          child: ProductItems(grocery: grocery[index]),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 15, left: 20, bottom: 20),
                child: Text(
                  "Recent Shop",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(
                    groceryItems.where((items) => items.isRecent).length,
                    (index) {
                      Grocery recent =
                          groceryItems
                              .where((items) => items.isRecent)
                              .toList()[index];
                      return Padding(
                        padding:
                            index == 0
                                ? EdgeInsets.symmetric(horizontal: 20)
                                : EdgeInsets.only(right: 20),
                        child: Container(
                          width: MediaQuery.of(context).size.width * 0.9,
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.shade100,
                                offset: Offset(4, 2),
                                blurRadius: 2,
                                spreadRadius: 2,
                              ),
                            ],
                          ),

                          child: Row(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.blue[50],
                                  borderRadius: BorderRadius.circular(15),
                                  image: DecorationImage(
                                    image: AssetImage(recent.image),
                                  ),
                                ),
                                padding: EdgeInsets.all(40),
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  children: [
                                    Text(
                                      recent.name,
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      recent.category,
                                      style: TextStyle(
                                        fontSize: 16,
                                        height: 2,
                                        color: Colors.grey,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      "\$${recent.price.toStringAsFixed(2)}",
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w500,
                                        letterSpacing: -2,
                                        color: Colors.green,
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Padding categoryItems() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(
          groceryCategories.length,
          (index) => GestureDetector(
            onTap: () {
              setState(() {
                categories = groceryCategories[index];
                categories == "ALL"
                    ? grocery = groceryItems
                    : grocery =
                        groceryItems
                            .where(
                              (element) =>
                                  element.category.toLowerCase() ==
                                  categories.toLowerCase(),
                            )
                            .toList();
              });
            },
            child: SizedBox(
              height: 50,
              child: Column(
                children: [
                  Text(
                    groceryCategories[index],
                    style: TextStyle(
                      fontSize:
                          categories == groceryCategories[index] ? 18 : 16,
                      color:
                          categories == groceryCategories[index]
                              ? textGreen
                              : Colors.black26,
                      fontWeight:
                          categories == groceryCategories[index]
                              ? FontWeight.w700
                              : FontWeight.w500,
                    ),
                  ),
                  categories == groceryCategories[index]
                      ? CircleAvatar(radius: 4, backgroundColor: textGreen)
                      : SizedBox(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Padding headerParts() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: "Welcome\n",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey,
                    letterSpacing: -1,
                  ),
                ),
                TextSpan(
                  text: "Ghost",
                  style: TextStyle(
                    fontSize: 25,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -1,
                    height: 1.1,
                  ),
                ),
              ],
            ),
          ),
          Spacer(),
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.amber,
              borderRadius: BorderRadius.circular(20),
              image: DecorationImage(
                image: AssetImage("assets/images/onboarding_profile.png"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
