import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app/repositories/cart_products_rep.dart';
import 'package:mobile_app/repositories/models/card_products_model.dart';
part 'cart_page_event.dart';
part 'cart_page_state.dart';

class CartPageBloc extends Bloc<CartPageEvent, CartPageState> {
  CartPageBloc(this.repository) : super(CartPageInitial()) {
    on<SumCartPageEvent>((event, emit) async {
      try {
        if (state is! CartPageLoaded) {
          emit(CartPageLoading());
        }
        final cart = await repository.loadCart();
        if (cart.isEmpty) {
          emit(CartPageNotLoaded());
        } else {
          emit(CartPageLoaded(cartItems: cart));
        }
      } catch (e) {
        emit(CartPageLoadingFailure(exception: e));
      }
    });
  }
  final CartProductsRep repository;
}
