import 'package:coffe_house_project/common/models/coffee_info.dart';
import 'package:coffe_house_project/presentation/basket_screen.dart/coffee_house_basket_screen.dart';
import 'package:coffe_house_project/presentation/main_screen_folder/widgets/coffee_house_appbar_widget.dart';
import 'package:coffe_house_project/presentation/main_screen_folder/widgets/coffee_house_bottom_part.dart';
import 'package:coffe_house_project/presentation/main_screen_folder/widgets/coffee_house_main_screen_coffees_list.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  final List<CoffeeInfo> coffees;
  const MyHomePage({super.key, required this.coffees});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final Map<int, List<CoffeeInfo>> _basket = {};
  int _totalPrice = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CoffeeHouseAppbarWidget(),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Text(
              'Plant-Based Drinks',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.normal),
            ),
            const SizedBox(height: 10),
            CoffeeHouseMainScreenCoffeesList(
              coffees: widget.coffees,
              onAdd: (coffee) {
                setState(() {
                  _totalPrice += coffee.price;
                  if (_basket.containsKey(coffee.id)) {
                    _basket[coffee.id]!.add(coffee);
                  } else {
                    _basket[coffee.id] = [coffee];
                  }
                });
              },
              onRemove: (coffee) {
                setState(() {
                  _totalPrice -= coffee.price;
                  if (_basket.containsKey(coffee.id)) {
                    if (_basket[coffee.id]!.length == 1) {
                      _basket.remove(coffee.id);
                    } else {
                      _basket[coffee.id]!.removeLast();
                    }
                  }
                });
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CoffeeHouseBottomPart(
          onBasketNavigate: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BasketScreen(
                  basket: _basket,
                ),
              ),
            );
          },
          total: _totalPrice,
        ),
      ),
    );
  }
}
