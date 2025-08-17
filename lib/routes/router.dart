import 'package:flutter/material.dart';
import 'package:mobile_app/features/cart_buy_page/view/cart_buy_page_screen.dart';
import 'package:mobile_app/features/cart_buy_success/view/cart_buy_success_screen.dart';
import 'package:mobile_app/features/cart_page/view/view.dart';
import 'package:mobile_app/features/product_page/goods_page.dart';
import 'package:mobile_app/features/main_page/main_page.dart';
import 'package:mobile_app/features/profile_edit/view/profile_edit_screen.dart';

class MyRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(
          builder: (context) => MainPageScreen(),
        );
      case '/goodspage':
        return MaterialPageRoute(
          builder: (context) => GoodsPageScreen(
            id: (settings.arguments as Map<String, dynamic>)['id'],
          ),
        );
      case '/profileedit':
        return MaterialPageRoute(builder: (context) => ProfileEditScreen());
      case '/cartpage':
        return MaterialPageRoute(builder: (context) => CartPageScreen());
      case '/cartpage/cartpagebuy':
        return MaterialPageRoute(
            builder: (context) => CartBuyPageScreen(
                  sum: settings.arguments as int,
                ));
      case '/cartpage/cartpagebuy/cartbuysuccess':
        return MaterialPageRoute(builder: (context) => CartBuySuccessScreen());
      default:
    }
    return MaterialPageRoute(
        builder: (context) => Scaffold(
              body: Text('no route defined'),
            ));
  }
}
