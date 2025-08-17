import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mobile_app/repositories/models/card_products_model.dart';

class CartBottom extends StatefulWidget {
  const CartBottom({super.key, required this.cartItems});

  final List<CardProductsModel> cartItems;

  @override
  State<CartBottom> createState() => _CartBottomState();
}

class _CartBottomState extends State<CartBottom> {
  final formatter = NumberFormat.decimalPattern('ru_RU');
  bool isButtonActive = true;
  @override
  Widget build(BuildContext context) {
    final totalSum = widget.cartItems.fold(0, (sum, item) {
      if (item.isChecked) {
        final cleaned = item.price.replaceAll(RegExp(r'[^0-9]'), '');
        final price = int.tryParse(cleaned) ?? 0;

        return sum + price * item.quantity;
      } else {
        return sum + 0;
      }
    });
    if (totalSum == 0) {
      isButtonActive = false;
    } else {
      isButtonActive = true;
    }
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        height: 100,
        padding: EdgeInsets.fromLTRB(16, 12, 16, 12),
        decoration: BoxDecoration(
          color: Color.fromRGBO(5, 0, 255, 1),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.moped, color: Colors.white, size: 20),
                    SizedBox(width: 4),
                    Text('2-3 дня', style: TextStyle(color: Colors.white)),
                  ],
                ),
                Text(
                  'Итого: ${formatter.format(totalSum)} р.',
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            Container(
              width: double.infinity,
              height: 44,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  colors: [
                    Color.fromRGBO(183, 21, 240, 0.63),
                    Color.fromRGBO(255, 255, 255, 1),
                  ],
                ),
              ),
              child: TextButton(
                onPressed: isButtonActive
                    ? () {
                        Navigator.of(context).pushNamed(
                          '/cartpage/cartpagebuy',
                          arguments: totalSum,
                        );
                      }
                    : null,
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Text(
                  'Оформить',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
