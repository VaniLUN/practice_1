import 'package:flutter_bloc/flutter_bloc.dart';

part 'cart_page_sum_state.dart';
part 'cart_page_sum_event.dart';

class CartPageSumBloc extends Bloc<CartPageSumEvent, CartPageSumState> {
  CartPageSumBloc() : super(CartPageSumInitial()) {
    on<ChangedCartPageSum>((event, emit) {
      // if (state is! CartPageSumLoaded) {
      //   emit(CartPageSumLoaded());
      // }

      emit(CartPageSumLoaded());
    });
  }
}
