import 'package:flutter/material.dart';

class AppHeader extends StatelessWidget
    implements PreferredSizeWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      title: const Text(
        "Product",
        style: TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  //doshite
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}