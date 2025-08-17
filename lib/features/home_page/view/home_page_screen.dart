import 'package:flutter/material.dart';
import 'package:mobile_app/features/home_page/widgets/goods_bar.dart';
import 'package:mobile_app/features/home_page/widgets/goods_board.dart';
import 'package:mobile_app/features/home_page/widgets/goods_grid.dart';
import 'package:mobile_app/repositories/goods_grid_rep.dart';
import 'package:mobile_app/repositories/models/goods_card_model.dart';

//*********************СОДЕРЖИМОЕ ГЛАВНОГО ЭКРАНА**********************/
class HomePageScreen extends StatefulWidget {
  const HomePageScreen({super.key});

  @override
  State<HomePageScreen> createState() => _HomePageScreenState();
}

class _HomePageScreenState extends State<HomePageScreen> {
  final List<String> boardImages = [
    'lib/assets/images/nike1.jpg',
    'lib/assets/images/nike1.jpg',
    'lib/assets/images/nike1.jpg',
  ];

  final List<GoodsCardModel> goodsGridData = GoodsGridRep().getGrid();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          GoodsBar(),
          GoodsBoard(boardImages: boardImages),
          GoodsGrid(
            goodsGridData: goodsGridData,
          )
        ],
      ),
    );
  }
}
