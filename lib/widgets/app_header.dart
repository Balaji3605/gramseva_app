import 'package:flutter/material.dart';
import 'app_logo.dart';

class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      title: const AppLogo(),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}