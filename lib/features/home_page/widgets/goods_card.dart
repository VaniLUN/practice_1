import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mobile_app/repositories/cart_products_rep.dart';
import 'package:mobile_app/repositories/models/goods_card_model.dart';

class GoodsCard extends StatefulWidget {
  const GoodsCard(
      {super.key,
      required this.goodsCardData,
      this.cardWidth,
      this.quantityOld});
  final GoodsCardModel goodsCardData;
  final double? cardWidth;
  final int? quantityOld;

  @override
  State<GoodsCard> createState() => _GoodsCardState();
}

class _GoodsCardState extends State<GoodsCard> {
  bool showQuantityPanel = false;
  int quantity = 1;
  Timer? hidePanelTimer;

  void _startHideTimer() {
    hidePanelTimer?.cancel();
    hidePanelTimer = Timer(Duration(seconds: 1), () async {
      await CartProductsRep().addProductToCart({
        'id': widget.goodsCardData.id,
        'title': widget.goodsCardData.title,
        'price': widget.goodsCardData.price,
        'image': widget.goodsCardData.image,
        'quantity': quantity,
        'isChecked': true,
      });
      setState(() {
        showQuantityPanel = false;
        quantity = 1;
      });
    });
  }

  void _restartHideTimer() {
    _startHideTimer();
  }

  @override
  void dispose() {
    hidePanelTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(context).pushNamed(
          '/goodspage',
          arguments: {'id': widget.goodsCardData.id},
        );
      },
      child: Container(
        width: widget.cardWidth,
        padding: EdgeInsets.fromLTRB(5, 10, 5, 2),
        decoration: BoxDecoration(
          color: Color.fromRGBO(253, 253, 253, 0.3),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: Image.asset(
                widget.goodsCardData.image,
                width: double.infinity,
                height: 160,
                fit: BoxFit.cover,
                alignment: Alignment.center,
              ),
            ),
            SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.goodsCardData.title,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 12,
                  ),
                ),
                Text(widget.goodsCardData.sizes,
                    style: TextStyle(
                      color: Color.fromARGB(129, 129, 129, 1),
                      fontSize: 12,
                    )),
              ],
            ),
            Row(
              children: [
                Text(widget.goodsCardData.price,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    )),
              ],
            ),
            SizedBox(height: 2),
            showQuantityPanel
                ? Container(
                    height: 36,
                    margin: EdgeInsets.fromLTRB(20, 6, 20, 0),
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
                            _restartHideTimer();
                          }),
                          Text("$quantity",
                              style: TextStyle(color: Colors.white)),
                          _circleButton("+", () {
                            setState(() {
                              quantity++;
                            });
                            _restartHideTimer();
                          }),
                        ],
                      ),
                    ),
                  )
                : ElevatedButton(
                    onPressed: () {
                      setState(() {
                        showQuantityPanel = true;
                      });
                      _startHideTimer();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromRGBO(0, 10, 255, 0.63),
                      minimumSize: Size(double.infinity, 36),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Text(
                      'В корзину',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
          ],
        ),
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
