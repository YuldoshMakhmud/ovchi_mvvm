import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:ovchi/views/checkout/payment.dart';
import 'package:provider/provider.dart';
import 'package:ovchi/providers/cart_provider.dart';
import 'package:ovchi/providers/user_provider.dart';
import 'package:ovchi/views/auth/check_user_status.dart';
import 'package:ovchi/views/auth/create_account_page.dart';
import 'package:ovchi/views/auth/login_page.dart';
import 'package:ovchi/views/bottonNav/home_page.dart';
import 'package:ovchi/views/bottonNav/navPages/cart_page.dart';
import 'package:ovchi/views/bottonNav/navPages/orders/order_details_page.dart';
import 'package:ovchi/views/bottonNav/navPages/orders/orders_page.dart';
import 'package:ovchi/views/bottonNav/navPages/profile/edit_profile_page.dart';
import 'package:ovchi/views/checkout/checkout_page.dart';
import 'package:ovchi/views/coupons/coupons_page.dart';
import 'package:ovchi/views/products/product_details_page.dart';
import 'package:ovchi/views/products/show_products_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => UserProvider()),
        ChangeNotifierProvider(create: (context) => CartProvider()),
      ],
      child: MaterialApp(
        title: 'ovchi',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          fontFamily: 'Roboto-VariableFont_wdth,wght',
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
          useMaterial3: true,
        ),
        routes: {
          "/": (context) => CheckUserStatus(),
          "/login": (context) => LoginPage(),
          "/signup": (context) => CreateAccountPage(),
          "/home": (context) => HomePage(),
          "/show_specific_products": (context) => ShowProductsPage(),
          "/product_details": (context) => ProductDetailsPage(),
          "/coupons": (context) => CouponsPage(),
          "/cart": (context) => CartPage(),
          "/checkout": (context) => CheckoutPage(),
          "/edit_profile": (context) => EditProfilePage(),
          "/orders": (context) => OrdersPage(),
          "/order_details": (context) => OrderDetailsPage(),
          "/payment": (context) => PaymentPage(),
        },
      ),
    );
  }
}
