import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:mobile_app/features/cart_page/widgets/cart_bar.dart';
import 'package:mobile_app/features/cart_page/widgets/cart_bottom.dart';
import 'package:mobile_app/features/cart_page/widgets/cart_list.dart';
import 'package:mobile_app/repositories/cart_products_rep.dart';
import 'package:mobile_app/repositories/models/card_products_model.dart';

import '../bloc/cart_page_bloc.dart';

class CartPageScreen extends StatefulWidget {
  const CartPageScreen({super.key});

  @override
  State<CartPageScreen> createState() => _CartPageScreenState();
}

class _CartPageScreenState extends State<CartPageScreen> {
  final _resultCart = CartPageBloc(GetIt.I<CartProductsRep>());
  //final _checkCart = CartPageSumBloc();
  List<CardProductsModel> cartItems = [];

  @override
  void initState() {
    _resultCart.add(SumCartPageEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0500FF), Color.fromARGB(255, 255, 255, 255)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            CartBar(),
            BlocBuilder(
                bloc: _resultCart,
                builder: (context, state) {
                  if (state is CartPageLoaded) {
                    return Expanded(
                      child: Column(
                        children: [
                          CartList(
                            cartItems: state.cartItems,
                            resultCart: _resultCart,
                          ),
                          CartBottom(cartItems: state.cartItems),
                        ],
                      ),
                    );
                  }
                  if (state is CartPageNotLoaded) {
                    return Expanded(
                        child: Center(
                      child: Text('Корзина пуста'),
                    ));
                  }
                  if (state is CartPageLoadingFailure) {
                    return Expanded(
                        child: Center(
                      child: Text('Ошибка загрузки корзины'),
                    ));
                  }
                  return Expanded(
                      child: Center(
                    child: CircularProgressIndicator(),
                  ));
                }),
          ],
        ),
      ),
    );
  }
}
