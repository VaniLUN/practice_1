import 'package:flutter/material.dart';

class ProductPrice extends StatefulWidget {
  const ProductPrice({super.key, required this.price, required this.sizes});

  final String price;
  final List<List<String>> sizes;

  @override
  State<ProductPrice> createState() => _ProductPriceState();
}

class _ProductPriceState extends State<ProductPrice> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Цена:',
                style: TextStyle(fontSize: 20),
              ),
              Text(
                widget.price,
                style: TextStyle(fontSize: 32),
              ),
            ],
          ),
          SizedBox(
            height: 20,
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Размеры',
              style: TextStyle(fontSize: 14),
            ),
          ),
          SizedBox(height: 5),
          Align(
            alignment: Alignment.topLeft,
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.start,
              children: widget.sizes.map((s) {
                return Container(
                  height: 57,
                  width: 45,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.white,
                      width: 0.5,
                    ),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Column(
                    children: [
                      SizedBox(height: 7),
                      Text(s[0], textAlign: TextAlign.center),
                      Text(s[1], textAlign: TextAlign.center),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
