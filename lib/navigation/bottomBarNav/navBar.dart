import 'package:flutter/material.dart';
import 'package:sonare/feature/home/page/homePage.dart';
import 'package:sonare/style/icon.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const Homepage(),
    const Center(child: Text("Orders")),
    const Center(child: Text("Acounts")),
    const Center(child: Text("Support")),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        return Scaffold(
          backgroundColor: Colors.red,
          body: _pages[_selectedIndex],
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.all(8.0),
            child: BottomNavigationBar(
              backgroundColor: Colors.blue,
              elevation: 0,
              type: BottomNavigationBarType
                  .fixed, // important if more than 3 items
              currentIndex: _selectedIndex,

              //selectedItemColor: Colors.teal,
              // unselectedItemColor: Colors.grey,
              onTap: _onItemTapped,
              items: [
                BottomNavigationBarItem(
                  icon: Image.asset(IconStyle.HomeIcon(), scale: 13),
                  label: "Home",
                ),
                BottomNavigationBarItem(
                  icon: Image.asset(IconStyle.CartIcon(), scale: 13),
                  label: "Orders",
                ),
                BottomNavigationBarItem(
                  icon: Image.asset(IconStyle.nameIcon(), scale: 13),
                  label: "Acounts",
                ),
                BottomNavigationBarItem(
                  icon: Image.asset(IconStyle.infoIcon(), scale: 13),
                  label: "Support",
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
