import 'package:flutter/material.dart';
import 'package:mobile_app/repositories/cart_products_rep.dart';

class CartBuyButton extends StatelessWidget {
  const CartBuyButton({super.key});

  Future<void> _deleteitems() async {
    await CartProductsRep().removeCheckedItems();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        margin: EdgeInsets.fromLTRB(8, 0, 8, 12),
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
          onPressed: () {
            _deleteitems();
            Navigator.of(context).pushNamed(
              '/cartpage/cartpagebuy/cartbuysuccess',
            );
          },
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          child: Text(
            'Оплатить',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}
