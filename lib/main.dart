import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:mobile_app/app.dart';
import 'package:mobile_app/repositories/cart_products_rep.dart';

void main() {
  GetIt.I.registerLazySingleton<CartProductsRep>(() => CartProductsRep());
  runApp(const MyApp());
}
