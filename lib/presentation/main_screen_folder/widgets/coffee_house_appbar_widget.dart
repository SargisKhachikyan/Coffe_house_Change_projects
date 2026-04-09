import 'package:flutter/material.dart';

class CoffeeHouseAppbarWidget extends StatelessWidget
    implements PreferredSizeWidget {
  const CoffeeHouseAppbarWidget({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color.fromARGB(255, 212, 38, 26),
      title: Center(
        child: Text(
          'Coffee House',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
