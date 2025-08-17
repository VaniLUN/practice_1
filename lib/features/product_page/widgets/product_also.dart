import 'package:flutter/material.dart';
import 'package:mobile_app/features/home_page/widgets/goods_card.dart';

class ProductAlso extends StatefulWidget {
  const ProductAlso({super.key, required this.seeAlso});

  final List<dynamic> seeAlso;

  @override
  State<ProductAlso> createState() => _ProductAlsoState();
}

class _ProductAlsoState extends State<ProductAlso> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 15),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            'Может подойти',
            style: TextStyle(fontSize: 14),
          ),
        ),
        SizedBox(
          height: 265,
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 8),
            scrollDirection: Axis.horizontal,
            itemCount: widget.seeAlso.length,
            separatorBuilder: (context, index) => SizedBox(width: 12),
            itemBuilder: (context, index) {
              return GoodsCard(
                goodsCardData: widget.seeAlso[index],
                cardWidth: 200,
              );
            },
          ),
        ),
      ],
    );
  }
}
