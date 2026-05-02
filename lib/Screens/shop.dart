import 'package:flutter/material.dart';
import 'package:shop/data/products_details.dart';
import 'package:shop/widgets/products_card.dart';

class Shop extends StatefulWidget {
  const Shop({Key? key}) : super(key: key);

  @override
  State<Shop> createState() => _HomeState();
}

class _HomeState extends State<Shop> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(left: 2),
              child: Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_ios, size: 15),
                  onPressed: () {},
                ),
              ),
            ),
          ),

          searchBox(hintText: 'sports shoes'),

          Expanded(
            child: Container(
              padding: EdgeInsets.all(10),
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.elliptical(30, 30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Products'),
                      TextButton(onPressed: () {}, child: Text('See All')),
                    ],
                  ),

                  Expanded(
                    child: GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 15,
                            mainAxisSpacing: 15,
                            childAspectRatio: 0.45,
                          ),
                      padding: const EdgeInsets.all(13),
                      itemCount: productsList.length,
                      itemBuilder: (context, index) {
                        return ProductCard(product: productsList[index]);
                      },
                    ),
                  ),
                ],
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
    padding: const EdgeInsets.only(left: 1, right: 1, top: 20),
    margin: const EdgeInsets.only(left: 16, right: 13, top: 0),

    child: Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: hintText,
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 6),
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
              Icons.filter_alt,
              color: Color.fromARGB(255, 15, 15, 15),
            ),
            onPressed: () {},
          ),
        ),
      ],
    ),
  );
}
