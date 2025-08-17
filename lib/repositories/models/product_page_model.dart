// ignore_for_file: public_member_api_docs, sort_constructors_first

class ProductPageModel {
  ProductPageModel({
    required this.id,
    required this.title,
    required this.pageViewImages,
    required this.price,
    required this.sizes,
    required this.description,
    required this.seeAlso,
  });

  final String id;
  final String title;
  final List<String> pageViewImages;
  final String price;
  final List<List<String>> sizes;
  final List<String> description;
  final List<dynamic> seeAlso;
}
