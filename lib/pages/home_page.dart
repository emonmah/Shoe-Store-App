import 'package:e_commerce/components/bottom_nav_bar.dart';
import 'package:e_commerce/pages/cart_page.dart';
import 'package:e_commerce/pages/shop_page.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedindex = 0;

  void navigateBottomBar(int i) {
    setState(() {
      _selectedindex = i;
    });
  }

  final List<Widget> _pages = [const ShopPage(), const CartPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      bottomNavigationBar: BottomNavBar(
        onTabChange: (index) => navigateBottomBar(index),
      ),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Padding(
              padding: EdgeInsets.only(left: 12.0),
              child: Icon(Icons.menu, color: Colors.black),
            ),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
      ),

      drawer: Drawer(
        backgroundColor: Colors.grey[600],
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
           children: [Column(
          children: [
            DrawerHeader(
              child: Image.asset("lib/shoes/logo.png"),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Divider(
                  color: Colors.grey[500],
                ),
                ),
              const Padding(
                padding: EdgeInsets.only(left: 25.0),
                child: ListTile(
                  leading: Icon(
                    Icons.home,
                    color: Colors.white,
                    ),
                 title: Text(
                  "H O M E",
                  style: TextStyle(
                    color: Colors.white,
                  ),
                 ),
                ), 
              ),

              const Padding(
                padding: EdgeInsets.only(left: 25.0),
                child: ListTile(
                  leading: Icon(
                    Icons.info,
                    color: Colors.white,
                    ),
                 title: Text(
                  "A B O U T",
                  style: TextStyle(
                    color: Colors.white,
                  ),
                 ),
                ), 
              ),
          ]
        ),
              const Padding(
                padding: EdgeInsets.only(left: 25.0, bottom: 25.0),
                child: ListTile(
                  leading: Icon(
                    Icons.logout,
                    color: Colors.white,
                    ),
                 title: Text(
                  "L O G O U T",
                  style: TextStyle(
                    color: Colors.white,
                  ),
                 ),
                ), 
              ),
          ],
        ),
      ),
      body: _pages[_selectedindex],
    );
  }
}
