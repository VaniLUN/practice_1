part of 'cart_page_bloc.dart';

class CartPageState {}

class CartPageInitial extends CartPageState {}

class CartPageLoading extends CartPageState {}

class CartPageLoaded extends CartPageState {
  final List<CardProductsModel> cartItems;

  CartPageLoaded({required this.cartItems});
}

class CartPageNotLoaded extends CartPageState {}

class CartPageLoadingFailure extends CartPageState {
  final Object? exception;

  CartPageLoadingFailure({required this.exception});
}
