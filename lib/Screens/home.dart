import 'package:flutter/material.dart';
import 'package:shop/data/product_details.dart';
import 'package:shop/widgets/product_card.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          searchBox(hintText: "sports Shoes"),

          const SizedBox(height: 10),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(20),
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.elliptical(30, 30),
                ),
              ),
              child: ListView.builder(
                padding: const EdgeInsets.all(13),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  return ProductCard(product: products[index]);
                },
              ),
            ),
          ),
        ],
      ),

      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(16),
        child: NavigationBar(
          height: 50,

          backgroundColor: const Color.fromARGB(255, 5, 5, 5),
          selectedIndex: 0,
          indicatorColor: const Color.fromARGB(0, 14, 13, 13),
          destinations: [
            NavigationDestination(
              icon: Icon(Icons.home_filled, size: 20, color: Colors.white),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.search_sharp, size: 20, color: Colors.white),
              label: 'Search',
            ),
            NavigationDestination(
              icon: Icon(Icons.favorite_border, size: 20, color: Colors.white),
              label: 'Favorite',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_rounded, size: 20, color: Colors.white),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}

Widget searchBox({String hintText = "Search products"}) {
  return Container(
    height: 70,
    padding: const EdgeInsets.only(left: 0, right: 16, top: 30),
    margin: const EdgeInsets.only(left: 16, right: 16),

    child: Row(
      children: [
        IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 15),
          onPressed: () {},
        ),
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: hintText,
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(40),
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Container(
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 241, 239, 239),
            borderRadius: BorderRadius.circular(10),
          ),
          child: IconButton(
            icon: const Icon(
              Icons.shopping_cart,
              color: Color.fromARGB(255, 15, 15, 15),
            ),
            onPressed: () {},
          ),
        ),
      ],
    ),
  );
}
