import 'package:mobile_app/repositories/data/goods_page_data.dart';
import 'package:mobile_app/repositories/goods_grid_rep.dart';
import 'package:mobile_app/repositories/models/product_page_model.dart';

class ProductPageRep {
  ProductPageModel getPage(String id) {
    final dataArr = goodsPageData.where((element) => element['id'] == id);
    final data = dataArr.first;
    final dataAlso = GoodsGridRep().getGrid();
    return ProductPageModel(
        id: data['id'],
        title: data['title'],
        pageViewImages: data['pageViewImages'],
        price: data['price'],
        sizes: data['sizes'],
        description: data['description'],
        seeAlso: data['seeAlso']
            .map((index) => dataAlso.firstWhere((item) => item.id == index))
            .toList());
  }
}
