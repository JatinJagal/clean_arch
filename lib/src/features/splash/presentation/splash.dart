import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shoppy_app/src/features/auth/presentation/pages/login_page.dart';
import 'package:shoppy_app/src/features/auth/presentation/provider/auth_provider.dart';
import 'package:shoppy_app/src/features/home/presentation/pages/bottom_nav_page.dart';

class Splash extends ConsumerStatefulWidget {
  const Splash({super.key});

  @override
  ConsumerState<Splash> createState() => _SplashState();
}

class _SplashState extends ConsumerState<Splash> {
  @override
  void initState() {
    Timer(const Duration(seconds: 2), () {
      navigateToNext();
    });

    super.initState();
  }

  navigateToNext() async {
    // ref.read(productStateNotifierProvider.notifier).getProducts();
    // print("object");
    await ref.read(authLocalDataSourceProvider).getToken().then(
      (token) {
        if (kDebugMode) {
          print("This is $token");
        }
        if (token != "") {
          Navigator.pushAndRemoveUntil(
            // ignore: use_build_context_synchronously
            context,
            MaterialPageRoute(
              builder: (context) => const BottomNavPage(),
            ),
            (route) => false,
          );
        } else {
          Navigator.pushAndRemoveUntil(
            // ignore: use_build_context_synchronously
            context,
            MaterialPageRoute(
              builder: (context) => const LoginPage(),
            ),
            (route) => false,
          );
        }
      },
    );
    /*  print("object $token");
    if (token != null || token != "") {
     
    } else {
      
    }*/
  }

  /*
  
   */

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          height: 100,
          width: 100,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [
                Theme.of(context).primaryColor,
                // ignore: deprecated_member_use
                Theme.of(context).primaryColor.withOpacity(0.7),
              ],
            ),
            boxShadow: [
              BoxShadow(
                // ignore: deprecated_member_use
                color: Theme.of(context).primaryColor.withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: const Icon(
            Icons.shopping_bag_outlined,
            size: 50,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
