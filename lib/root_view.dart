import 'package:flutter/material.dart';
import 'package:runway/features/Home/view/home_view.dart';
import 'package:runway/features/auth/view/profile_view.dart';
import 'package:runway/features/bag/view/bag_view.dart';
import 'package:runway/features/favourite/view/favourite_view.dart';

class RootView extends StatefulWidget {
  const RootView({super.key});

  @override
  State<RootView> createState() => _RootViewState();
}

class _RootViewState extends State<RootView> {
  late PageController controller = PageController();
  final List<Widget> _screens = [
    HomeView(),
    FavouriteView(),
    BagView(),
    ProfileView(),
  ];

  int currentScreen = 0;

  @override
  void initState() {
    controller = PageController(initialPage: currentScreen);
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        physics: NeverScrollableScrollPhysics(),
        controller: controller,
        children: _screens,
      ),

      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: currentScreen,

          onTap: (index) {
            setState(() {
              currentScreen = index;
            });
            controller.jumpToPage(index);
          },
          elevation: 0,
          backgroundColor: Colors.transparent,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.grey.shade700,
          items: [
            BottomNavigationBarItem(
              icon: Icon(
                currentScreen == 0 ? Icons.home_filled : Icons.home_outlined,
              ),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                currentScreen == 1
                    ? Icons.favorite
                    : Icons.favorite_border_outlined,
              ),
              label: 'Favourite',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                currentScreen == 2
                    ? Icons.shopping_bag
                    : Icons.shopping_bag_outlined,
              ),
              label: 'Bag',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                currentScreen == 3 ? Icons.person : Icons.person_outline,
              ),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
