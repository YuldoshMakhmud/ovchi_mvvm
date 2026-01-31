import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:ovchi/providers/user_provider.dart';

import 'navPages/cart_page.dart';
import 'navPages/defaultPage/default_page.dart';
import 'navPages/orders/orders_page.dart';
import 'navPages/profile/profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int chosenIndex = 0;

  List navPages = [DefaultPage(), OrdersPage(), CartPage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navPages[chosenIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: chosenIndex,
        onTap: (index) {
          setState(() {
            chosenIndex = index;
          });
        },
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        items: [
          BottomNavigationBarItem(
            backgroundColor: Colors.blueAccent,
            icon: Icon(Icons.home_outlined),
            label: "Asosiy",
          ),
          BottomNavigationBarItem(
            backgroundColor: Colors.blueAccent,
            icon: Icon(Icons.local_shipping_outlined),
            label: "Buyurtmalar",
          ),
          BottomNavigationBarItem(
            backgroundColor: Colors.blueAccent,
            icon: Icon(Icons.shopping_cart_outlined),
            label: "Savat",
          ),
          BottomNavigationBarItem(
            backgroundColor: Colors.blueAccent,
            icon: Lottie.asset('assets/lottie/boat.json', height: 40),
            label: "Profil",
          ),
        ],
      ),
    );
  }
}
