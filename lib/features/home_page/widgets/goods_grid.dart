import 'package:flutter/material.dart';
import 'package:mobile_app/features/home_page/widgets/goods_card.dart';
import 'package:mobile_app/repositories/models/goods_card_model.dart';

class GoodsGrid extends StatefulWidget {
  const GoodsGrid({super.key, required this.goodsGridData});
  final List<GoodsCardModel> goodsGridData;
  @override
  State<GoodsGrid> createState() => _GoodsGridState();
}

class _GoodsGridState extends State<GoodsGrid> {
  // late final _info;

  // @override
  // void initState() {
  //   _loadinfo;
  //   super.initState();
  // }

  // Future<void> _loadinfo() async {
  //   _info = await CartProductsRep().loadCart();
  // }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Text('Подборка для вас',
              style: TextStyle(
                fontSize: 20,
              )),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GridView.builder(
                itemCount: widget.goodsGridData.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  mainAxisExtent: 264,
                ),
                itemBuilder: (context, index) {
                  return GoodsCard(
                    goodsCardData: widget.goodsGridData[index],
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
