// ignore_for_file: deprecated_member_use

import 'package:coffe_house_project/common/models/coffee_info.dart';
import 'package:flutter/material.dart';

class CoffeeCardWidget extends StatefulWidget {
  final Function()? onAdd;
  final Function() onRemove;
  final CoffeeInfo coffee;

  const CoffeeCardWidget(
      {super.key,
      required this.coffee,
      required this.onAdd,
      required this.onRemove});

  @override
  State<CoffeeCardWidget> createState() => _CoffeeCardWidgetState();
}

class _CoffeeCardWidgetState extends State<CoffeeCardWidget> {
  bool _isFavorite = false;
  bool _isAdded = false;
  int _addedAmount = 1;

  @override
  void initState() {
    super.initState();
  }

  void _onCardPlusTap() {
    if (widget.onAdd == null) {
      return;
    }
    widget.onAdd!();
    setState(() {
      if (!_isAdded) {
        _isAdded = true;
      }
      _addedAmount++;
    });
  }

  void _onCardPlusDoubleTap() {
    if (widget.onAdd == null) {
      return;
    }
    if (_addedAmount == 0) {
      return;
    }
    if (_addedAmount == 1) {
      widget.onRemove();
      setState(() {
        _addedAmount = 0;
        _isAdded = false;
      });
      return;
    }
    widget.onRemove();
    setState(() {
      _addedAmount--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 5),
      child: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    widget.coffee.image,
                    height: 150,
                    width: 120,
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.coffee.name,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        widget.coffee.description,
                        style: TextStyle(
                          color: Colors.black.withOpacity(0.5),
                          fontSize: 18,
                        ),
                      ),
                      SizedBox(height: 71),
                      Text(
                        '${widget.coffee.price} Դրամ',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10, width: 10),
                Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: IconButton(
                        icon: Icon(
                          _isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: _isFavorite ? Colors.red : null,
                        ),
                        onPressed: () {
                          setState(() {
                            _isFavorite = !_isFavorite;
                          });
                        },
                      ),
                    ),
                    SizedBox(height: 75),
                    GestureDetector(
                      onDoubleTap: _onCardPlusDoubleTap,
                      onTap: _onCardPlusTap,
                      child: Container(
                        decoration: BoxDecoration(
                          color: _isAdded
                              ? Colors.green.shade100
                              : Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Center(
                              child: _addedAmount > 0
                                  ? Text(
                                      '+$_addedAmount',
                                      style: TextStyle(
                                        color: Colors.green,
                                      ),
                                    )
                                  : Icon(Icons.add)),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
