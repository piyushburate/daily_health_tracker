import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import '../controllers/auth_controller.dart';

class LoginView extends StatelessWidget {
  final AuthController _authController = Get.put(AuthController());

  LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final colorsScheme = Theme.of(context).colorScheme;
    if (_authController.isLoggedInUser()) {
      Future.microtask(() {
        return Get.toNamed('/home');
      });
    }
    return Scaffold(
      body: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 40,
        children: [
          Center(
            child: Image.asset(
              'assets/images/meditate.png',
              height: 300,
              width: 350,
              fit: BoxFit.cover,
            ),
          ),
          Text(
            'Daily Health Tracker',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: colorsScheme.primary,
            ),
          ),
          ElevatedButton.icon(
            onPressed: () => _authController.login(),
            label: Text("Continue with Google"),
            icon: Brand(Brands.google, size: 24),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.grey.shade800,
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              textStyle: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(100),
                side: BorderSide(color: Colors.grey.shade300, width: 0.2),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
