import 'package:flutter/material.dart';

class CoffeeHouseBottomPart extends StatelessWidget {
  final int total;
  final Function() onBasketNavigate;

  const CoffeeHouseBottomPart(
      {super.key, required this.total, required this.onBasketNavigate});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onBasketNavigate,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        margin: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 212, 38, 26),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'In total:',
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            Text(
              '$total ֏',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
