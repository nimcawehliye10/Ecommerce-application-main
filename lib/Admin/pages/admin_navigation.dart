import 'package:ecommerce_app/Admin/pages/admin_profile.dart';
import 'package:ecommerce_app/Admin/pages/dashboard_page.dart';
import 'package:ecommerce_app/Admin/pages/order_page.dart';
import 'package:ecommerce_app/Admin/pages/product_list_page.dart';
import 'package:ecommerce_app/Admin/pages/product_test_screen.dart';
import 'package:ecommerce_app/Admin/pages/users_list_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/customers_provider.dart';

class AdminNavigation extends StatefulWidget {
  const AdminNavigation({super.key});

  @override
  State<AdminNavigation> createState() => _AdminNavigationState();
}

class _AdminNavigationState extends State<AdminNavigation> {
  int currentpage=0;
   List<Widget> get pages => [
      DashboardPage(),
      OrderPage(),
      // ProductTestScreen(),
      ProductListPage(),
      ChangeNotifierProvider(
        create: (_) => UsersProvider(),
        child: UsersListPage(),
      ),
      AdminProfile(),
    ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:pages[currentpage] ,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentpage,
        onTap: (value){
          setState(() {
            currentpage=value;
          });
        },
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        items: [
        BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart),label: "Orders"),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_bag),label: "Products"),
        BottomNavigationBarItem(icon: Icon(Icons.people),label: "Users"),
        BottomNavigationBarItem(icon: Icon(Icons.person),label: "Profile"),
      ]),
    );
  }
}