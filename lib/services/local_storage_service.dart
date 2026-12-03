import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product.dart';

class LocalStorageService {
  static const String _cartKey = 'bytely_cart';
  static const String _wishlistKey = 'bytely_wishlist';
  static const String _ordersKey = 'bytely_orders';

  // --- CART OPERATIONS ---
  static Future<List<Map<String, dynamic>>> getCart() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString(_cartKey);
    if (data == null) return [];
    return List<Map<String, dynamic>>.from(jsonDecode(data));
  }

  static Future<void> addToCart(Product product, String selectedColor) async {
    final prefs = await SharedPreferences.getInstance();
    final cart = await getCart();
    final index = cart.indexWhere(
      (item) => item['product']['id'] == product.id && item['color'] == selectedColor,
    );

    if (index != -1) {
      cart[index]['quantity'] += 1;
    } else {
      cart.add({
        'product': product.toJson(),
        'color': selectedColor,
        'quantity': 1,
      });
    }
    await prefs.setString(_cartKey, jsonEncode(cart));
  }

  static Future<void> updateQuantity(int index, int delta) async {
    final prefs = await SharedPreferences.getInstance();
    final cart = await getCart();
    cart[index]['quantity'] += delta;
    if (cart[index]['quantity'] <= 0) {
      cart.removeAt(index);
    }
    await prefs.setString(_cartKey, jsonEncode(cart));
  }

  static Future<void> clearCart() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_cartKey);
  }

  // --- WISHLIST OPERATIONS ---
  static Future<List<Product>> getWishlist() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString(_wishlistKey);
    if (data == null) return [];
    final List decoded = jsonDecode(data);
    return decoded.map((e) => Product.fromJson(e)).toList();
  }

  static Future<void> toggleWishlist(Product product) async {
    final prefs = await SharedPreferences.getInstance();
    final list = await getWishlist();
    final exists = list.any((item) => item.id == product.id);
    if (exists) {
      list.removeWhere((item) => item.id == product.id);
    } else {
      list.add(product);
    }
    await prefs.setString(_wishlistKey, jsonEncode(list.map((e) => e.toJson()).toList()));
  }

  // --- ORDERS OPERATIONS ---
  static Future<List<Map<String, dynamic>>> getOrders() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString(_ordersKey);
    if (data == null) return [];
    return List<Map<String, dynamic>>.from(jsonDecode(data));
  }

  static Future<void> placeOrder(Map<String, dynamic> order) async {
    final prefs = await SharedPreferences.getInstance();
    final orders = await getOrders();
    orders.insert(0, order);
    await prefs.setString(_ordersKey, jsonEncode(orders));
    await clearCart();
  }
}