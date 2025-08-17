import 'package:flutter/material.dart';
import 'package:mobile_app/features/product_page/widgets/product_also.dart';
import 'package:mobile_app/features/product_page/widgets/product_board.dart';
import 'package:mobile_app/features/product_page/widgets/product_description.dart';
import 'package:mobile_app/features/product_page/widgets/product_price.dart';
import 'package:mobile_app/repositories/models/product_page_model.dart';
import 'package:mobile_app/repositories/product_page_rep.dart';

//**********ЭКРАН ТОВАРА***********/
class GoodsPageScreen extends StatefulWidget {
  const GoodsPageScreen({super.key, required this.id});
  final String id;

  @override
  State<GoodsPageScreen> createState() => _GoodsPageScreenState();
}

class _GoodsPageScreenState extends State<GoodsPageScreen> {
  late final ProductPageModel productInfo;
  @override
  void initState() {
    productInfo = ProductPageRep().getPage(widget.id);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 65,
            leading: Padding(
              padding: EdgeInsets.fromLTRB(10, 0, 0, 0),
              child: InkWell(
                borderRadius: BorderRadius.circular(100),
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: Container(
                  width: 41,
                  height: 41,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color.fromRGBO(255, 255, 255, 0.2),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.chevron_left,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ),
              ),
            ),
            title: Text(productInfo.title),
            floating: true,
            snap: true,
            backgroundColor: Color(0xFF0500FF),
            foregroundColor: Colors.white,
          ),
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF0500FF), Color.fromARGB(255, 144, 0, 255)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProductBoard(boardImages: productInfo.pageViewImages),
                  ProductPrice(
                      price: productInfo.price, sizes: productInfo.sizes),
                  SizedBox(height: 16),
                  ProductDescription(description: productInfo.description),
                  ProductAlso(seeAlso: productInfo.seeAlso),
                  SizedBox(
                    height: 200,
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
