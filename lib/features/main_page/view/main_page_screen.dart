import 'package:flutter/material.dart';
import 'package:mobile_app/features/home_page/home_page.dart';
import 'package:mobile_app/features/profile_page/profile_page.dart';

//************ГЛАВНЫЙ ЭКРАН****************/
class MainPageScreen extends StatefulWidget {
  const MainPageScreen({super.key});

  @override
  State<MainPageScreen> createState() => _MainPageScreenState();
}

class _MainPageScreenState extends State<MainPageScreen> {
  int _selectedIndex = 1;

  List<Widget> pages = [
    ProfilePageScreen(),
    HomePageScreen(),
  ];

  void _onItemTapped(int index) {
    if (index == 2) {
      Navigator.of(context).pushNamed(
        '/cartpage',
      );
    } else {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromRGBO(5, 0, 255, 1),
                Color.fromRGBO(255, 255, 255, 1)
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: pages[_selectedIndex]),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10),
            topRight: Radius.circular(10),
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10),
            topRight: Radius.circular(10),
          ),
          child: BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            items: [
              BottomNavigationBarItem(
                icon: ColorFiltered(
                  colorFilter: ColorFilter.mode(
                    _selectedIndex == 0
                        ? const Color.fromARGB(255, 255, 255, 255)
                        : const Color.fromARGB(128, 255, 255, 255),
                    BlendMode.srcIn,
                  ),
                  child: Image.asset(
                    'lib/assets/icons/profile_icon.png',
                    width: 32,
                    height: 32,
                  ),
                ),
                label: 'профиль',
              ),
              BottomNavigationBarItem(
                icon: ColorFiltered(
                  colorFilter: ColorFilter.mode(
                    _selectedIndex == 1
                        ? const Color.fromARGB(255, 255, 255, 255)
                        : const Color.fromARGB(128, 255, 255, 255),
                    BlendMode.srcIn,
                  ),
                  child: Image.asset(
                    'lib/assets/icons/vector1.png',
                    width: 32,
                    height: 32,
                  ),
                ),
                label: 'главная',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_basket),
                label: 'корзина',
              ),
            ],
            type: BottomNavigationBarType.fixed,
          ),
        ),
      ),
    );
  }
}
