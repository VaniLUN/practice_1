import 'package:mobile_app/repositories/data/goods_grid_data.dart';
import 'package:mobile_app/repositories/models/goods_card_model.dart';

class GoodsGridRep {
  List<GoodsCardModel> getGrid() {
    final data = goodsGridData;
    return data.map((i) {
      return GoodsCardModel(
          id: i['id'],
          title: i['title'],
          sizes: i['sizes'],
          price: i['price'],
          image: i['image']);
    }).toList();
  }
}
