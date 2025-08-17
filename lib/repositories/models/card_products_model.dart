class CardProductsModel {
  final String id;
  final String title;
  final String price;
  final String image;
  final int quantity;
  final bool isChecked;

  CardProductsModel({
    required this.id,
    required this.title,
    required this.price,
    required this.image,
    required this.quantity,
    required this.isChecked,
  });
}
