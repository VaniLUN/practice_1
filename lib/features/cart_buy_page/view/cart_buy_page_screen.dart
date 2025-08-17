import 'package:flutter/material.dart';
import 'package:mobile_app/features/cart_buy_page/widgets/cart_buy_button.dart';
import 'package:mobile_app/features/cart_buy_page/widgets/cart_buy_card.dart';

//************************ЭКРАН ЗАКАЗА ТОВАРОВ*************************/
class CartBuyPageScreen extends StatefulWidget {
  const CartBuyPageScreen({super.key, required this.sum});

  final int sum;
  @override
  State<CartBuyPageScreen> createState() => _CartBuyPageScreenState();
}

class _CartBuyPageScreenState extends State<CartBuyPageScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromRGBO(5, 0, 255, 1),
              Color.fromRGBO(255, 255, 255, 1)
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Stack(
          children: [
            SingleChildScrollView(
              child: CartBuyCard(
                sum: widget.sum,
              ),
            ),
            CartBuyButton(),
          ],
        ),
      ),
    );
  }
}
