import 'dart:convert';

import 'package:mobile_app/repositories/models/card_products_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartProductsRep {
  Future<void> addProductToCart(Map<String, dynamic> newProduct) async {
    final prefs = await SharedPreferences.getInstance();

    final jsonString = prefs.getString('cart');
    List<Map<String, dynamic>> cart = [];

    if (jsonString != null) {
      List decoded = jsonDecode(jsonString);
      cart = decoded.cast<Map<String, dynamic>>();
    }

    final index = cart.indexWhere((item) => item['id'] == newProduct['id']);

    if (index != -1) {
      cart[index]['quantity'] = newProduct['quantity'];
      cart[index]['isChecked'] = newProduct['isChecked'];
    } else {
      newProduct['quantity'] = newProduct['quantity'];
      cart.add(newProduct);
    }

    await prefs.setString('cart', jsonEncode(cart));
  }

  Future<List<CardProductsModel>> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString('cart');
    if (jsonString == null) return [];
    List decoded = jsonDecode(jsonString);
    List<Map<String, dynamic>> decodedCast =
        decoded.cast<Map<String, dynamic>>();
    return decodedCast
        .map((index) => CardProductsModel(
              id: index['id'],
              title: index['title'],
              price: index['price'],
              image: index['image'],
              quantity: index['quantity'],
              isChecked: index['isChecked'],
            ))
        .toList();
  }

  Future<void> removeCheckedItems() async {
    final prefs = await SharedPreferences.getInstance();

    final jsonString = prefs.getString('cart');
    if (jsonString == null) return;

    List decoded = jsonDecode(jsonString);
    List<Map<String, dynamic>> cart = decoded.cast<Map<String, dynamic>>();

    final items = cart.where((item) => item['isChecked'] == false).toList();

    await prefs.setString('cart', jsonEncode(items));
  }
}
