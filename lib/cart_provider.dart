import 'package:flutter/material.dart';
import 'models.dart';

class CartProvider extends ChangeNotifier {

  // key = id product
  // value = cart item
  final Map<String, CartItem> _items = {};

  Map<String, CartItem> get items => _items;

  // Total jumlah item
  int get itemCount {
    int count = 0;

    _items.forEach((key, cartItem) {
      count += cartItem.quantity;
    });

    return count;
  }

  // Total harga
  double get totalPrice {
    double total = 0.0;

    _items.forEach((key, cartItem) {
      total += cartItem.product.price * cartItem.quantity;
    });

    return total;
  }

  // Tambah produk
  void addToCart(Product product) {

    if (_items.containsKey(product.id)) {

      // kalau sudah ada → quantity +1
      _items[product.id]!.quantity += 1;

    } else {

      // kalau belum ada
      _items.putIfAbsent(
        product.id,
        () => CartItem(
          product: product,
          quantity: 1,
        ),
      );
    }

    notifyListeners();
  }

  // Kurangi quantity
  void decrementQuantity(String productId) {

    if (!_items.containsKey(productId)) return;

    if (_items[productId]!.quantity > 1) {

      _items[productId]!.quantity -= 1;

    } else {

      // hapus item kalau quantity tinggal 1
      _items.remove(productId);
    }

    notifyListeners();
  }

  // Checkout
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}