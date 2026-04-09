import 'package:coffe_house_project/common/models/coffee_info.dart';
import 'package:coffe_house_project/presentation/main_screen_folder/widgets/coffee_house_card.widget.dart';
import 'package:flutter/material.dart';

class CoffeeHouseMainScreenCoffeesList extends StatelessWidget {
  final List<CoffeeInfo> coffees;
  final Function(CoffeeInfo) onAdd;
  final Function(CoffeeInfo) onRemove;

  const CoffeeHouseMainScreenCoffeesList(
      {super.key,
      required this.onAdd,
      required this.onRemove,
      required this.coffees});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        color: Colors.grey[200],
        child: ListView.builder(
          itemCount: coffees.length,
          itemBuilder: (context, index) {
            final coffee = coffees[index];
            return CoffeeCardWidget(
              coffee: coffee,
              onAdd: () => onAdd(coffee),
              onRemove: () => onRemove(coffee),
            );
          },
        ),
      ),
    );
  }
}
