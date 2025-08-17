import 'package:flutter/material.dart';
import 'package:mobile_app/features/cart_page/bloc/cart_page_bloc.dart';

import 'package:mobile_app/features/cart_page/widgets/cart_tile.dart';
import 'package:mobile_app/repositories/models/card_products_model.dart';

class CartList extends StatefulWidget {
  const CartList(
      {super.key, required this.cartItems, required this.resultCart});

  final List<CardProductsModel> cartItems;
  final CartPageBloc resultCart;

  @override
  State<CartList> createState() => _CartListState();
}

class _CartListState extends State<CartList> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
          itemCount: widget.cartItems.length,
          itemBuilder: (context, index) {
            return CartTile(
              tileInfo: widget.cartItems[index],
              resultCart: widget.resultCart,
            );
          }),
    );
  }
}
