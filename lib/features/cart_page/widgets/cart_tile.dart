import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mobile_app/features/cart_page/bloc/cart_page_bloc.dart';
import 'package:mobile_app/repositories/cart_products_rep.dart';
import 'package:mobile_app/repositories/models/card_products_model.dart';

class CartTile extends StatefulWidget {
  const CartTile({super.key, required this.tileInfo, required this.resultCart});

  final CardProductsModel tileInfo;
  final CartPageBloc resultCart;

  @override
  State<CartTile> createState() => _CartTileState();
}

class _CartTileState extends State<CartTile> {
  late int quantity;
  late bool isChecked;
  int selectedSize = 42;
  Timer? hidePanelTimer;

  void _startTimer() {
    hidePanelTimer?.cancel();
    hidePanelTimer = Timer(Duration(seconds: 1), () async {
      await CartProductsRep().addProductToCart({
        'id': widget.tileInfo.id,
        'title': widget.tileInfo.title,
        'price': widget.tileInfo.price,
        'image': widget.tileInfo.image,
        'quantity': quantity,
        'isChecked': isChecked,
      });
      widget.resultCart.add(SumCartPageEvent());
    });
  }

  Future<void> _loadischecked() async {
    await CartProductsRep().addProductToCart({
      'id': widget.tileInfo.id,
      'title': widget.tileInfo.title,
      'price': widget.tileInfo.price,
      'image': widget.tileInfo.image,
      'quantity': quantity,
      'isChecked': isChecked,
    });
    widget.resultCart.add(SumCartPageEvent());
  }

  void _restartTimer() {
    _startTimer();
  }

  @override
  void dispose() {
    hidePanelTimer?.cancel();
    super.dispose();
  }

  @override
  void initState() {
    quantity = widget.tileInfo.quantity;
    isChecked = widget.tileInfo.isChecked;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Color.fromRGBO(255, 255, 255, 0.4),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              widget.tileInfo.image,
              width: 174,
              height: 116,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.tileInfo.title,
                    style: Theme.of(context).textTheme.bodyLarge),
                SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.tileInfo.price,
                        style: Theme.of(context).textTheme.bodyLarge),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Color.fromRGBO(5, 0, 255, 0.48),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<int>(
                          value: selectedSize,
                          onChanged: (value) {
                            setState(() {
                              selectedSize = value!;
                            });
                          },
                          dropdownColor: Color.fromRGBO(5, 0, 255, 1),
                          icon: Icon(Icons.keyboard_arrow_down,
                              color: Colors.white),
                          isExpanded: false,
                          style: TextStyle(color: Colors.white),
                          selectedItemBuilder: (context) {
                            return [41, 42, 43, 44].map((size) {
                              return Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  Text(
                                    'Размер',
                                    style: TextStyle(
                                      fontSize: 12,
                                      height: 0,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Text(
                                    '$size',
                                    style: TextStyle(
                                      height: 0,
                                      fontSize: 18,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              );
                            }).toList();
                          },
                          items: [41, 42, 43, 44].map((size) {
                            return DropdownMenuItem(
                              value: size,
                              child: Text(
                                size.toString(),
                                style: TextStyle(color: Colors.white),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    )
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 111,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: Color.fromRGBO(129, 129, 129, 1),
                          width: 0.5,
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(5, 2, 5, 2),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _circleButton("-", () {
                              setState(() {
                                if (quantity > 1) quantity--;
                              });
                              _restartTimer();
                            }),
                            Text("$quantity",
                                style: TextStyle(color: Colors.white)),
                            _circleButton("+", () {
                              setState(() {
                                quantity++;
                              });
                              _restartTimer();
                            }),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      width: 26,
                      height: 25.18,
                      decoration: BoxDecoration(
                        color: isChecked
                            ? Color.fromRGBO(5, 0, 255, 1)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      padding: EdgeInsets.all(2),
                      child: Checkbox(
                        value: isChecked,
                        onChanged: (value) {
                          setState(() {
                            isChecked = value!;
                          });
                          _loadischecked();
                        },
                        checkColor: Colors.white,
                        activeColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _circleButton(String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Color.fromRGBO(0, 10, 255, 0.63),
        ),
        child: Center(
          child: Text(label,
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}
