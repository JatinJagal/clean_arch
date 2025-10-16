import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shoppy_app/src/features/cart/presentation/page/cart_page.dart';
import 'package:shoppy_app/src/features/categories/presentation/page/categories_page.dart';
import 'package:shoppy_app/src/features/main/presentation/page/main_page.dart';
import 'package:shoppy_app/src/features/main/presentation/provider/product_provider.dart';
import 'package:shoppy_app/src/features/profile/presentation/page/profile_page.dart';
import 'package:shoppy_app/src/features/profile/presentation/providers/profile_provider.dart';

class BottomNavPage extends ConsumerStatefulWidget {
  const BottomNavPage({super.key});

  @override
  ConsumerState<BottomNavPage> createState() => _BottomNavPageState();
}

class _BottomNavPageState extends ConsumerState<BottomNavPage> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        ref.read(profileStateNotifierProvider.notifier).getUserProfile();
        ref.read(productStateNotifierProvider.notifier).getProducts();
      },
    );
    super.initState();
  }

  int _selectedIndex = 0;

  static final List<Widget> _pages = <Widget>[
    const MainPage(),
    const CategoriesPage(),
    const CartPage(),
    const ProfilePage()
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      extendBody: true, // Allows content to extend behind the bottom nav
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
          boxShadow: [
            BoxShadow(
              // ignore: deprecated_member_use
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 0,
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
          child: BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.transparent,
            elevation: 0,
            selectedItemColor: const Color(0xFF6C63FF), // Modern purple
            unselectedItemColor: Colors.grey[400],
            selectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
            unselectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 12,
            ),
            items: [
              BottomNavigationBarItem(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: _selectedIndex == 0
                      ? BoxDecoration(
                          // ignore: deprecated_member_use
                          color: const Color(0xFF6C63FF).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        )
                      : null,
                  child: Icon(
                    _selectedIndex == 0 ? Icons.home : Icons.home_outlined,
                    size: 24,
                  ),
                ),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: _selectedIndex == 1
                      ? BoxDecoration(
                          // ignore: deprecated_member_use
                          color: const Color(0xFF6C63FF).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        )
                      : null,
                  child: Icon(
                    _selectedIndex == 1
                        ? Icons.category
                        : Icons.category_outlined,
                    size: 24,
                  ),
                ),
                label: 'Categories',
              ),
              BottomNavigationBarItem(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: _selectedIndex == 2
                      ? BoxDecoration(
                          // ignore: deprecated_member_use
                          color: const Color(0xFF6C63FF).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        )
                      : null,
                  child: Stack(
                    children: [
                      Icon(
                        _selectedIndex == 2
                            ? Icons.shopping_cart
                            : Icons.shopping_cart_outlined,
                        size: 24,
                      ),
                      // Optional: Add cart badge
                      // Positioned(
                      //   right: 0,
                      //   top: 0,
                      //   child: Container(
                      //     padding: const EdgeInsets.all(2),
                      //     decoration: BoxDecoration(
                      //       color: Colors.red,
                      //       borderRadius: BorderRadius.circular(6),
                      //     ),
                      //     constraints: const BoxConstraints(
                      //       minWidth: 12,
                      //       minHeight: 12,
                      //     ),
                      //     child: const Text(
                      //       '3',
                      //       style: TextStyle(
                      //         color: Colors.white,
                      //         fontSize: 8,
                      //         fontWeight: FontWeight.bold,
                      //       ),
                      //       textAlign: TextAlign.center,
                      //     ),
                      //   ),
                      // ),
                    ],
                  ),
                ),
                label: 'Cart',
              ),
              BottomNavigationBarItem(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: _selectedIndex == 3
                      ? BoxDecoration(
                          // ignore: deprecated_member_use
                          color: const Color(0xFF6C63FF).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        )
                      : null,
                  child: Icon(
                    _selectedIndex == 3 ? Icons.person : Icons.person_outline,
                    size: 24,
                  ),
                ),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
