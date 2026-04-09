import 'package:coffe_house_project/common/models/coffee_info.dart';
import 'package:coffe_house_project/presentation/main_screen_folder/widgets/coffee_house_card.widget.dart';
import 'package:flutter/material.dart';

class BasketScreen extends StatefulWidget {
  final Map<int, List<CoffeeInfo>> basket;
  const BasketScreen({super.key, required this.basket});

  @override
  State<BasketScreen> createState() => _BasketScreenState();
}

class _BasketScreenState extends State<BasketScreen> {
  final List<CoffeeInfo> _basketCoffee = [];
  @override
  void initState() {
    for (final coffeeId in widget.basket.keys) {
      _basketCoffee.addAll(widget.basket[coffeeId]!);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 212, 38, 26),
        title: Text(
          'Basket',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: _basketCoffee.isEmpty
          ? Center(
              child: Text('No Coffee Yet'),
            )
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: _basketCoffee.length,
                      itemBuilder: (context, index) {
                        final coffee = _basketCoffee[index];
                        return CoffeeCardWidget(
                          coffee: coffee,
                          onAdd: () {},
                          onRemove: () {},
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
