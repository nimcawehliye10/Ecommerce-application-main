import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/cartModel.dart';
import '../../constant/constant.dart';
import '../../service/StorageService.dart';

class CartProvider with ChangeNotifier {
  cartModel _cart = cartModel(
    success: false,
    data: Data(
      items: [],
      cartSummary: CartSummary(totalItems: 0, totalValue: 0.0),
    ),
  );
  
  bool isLoading = false;
  String? errorMessage;

  CartProvider() {
    _initializeCart();
  }

  cartModel get cart => _cart;

  Future<void> _initializeCart() async {
    await fetchCartFromAPI();
  }

  // Fetch cart from API
  Future<void> fetchCartFromAPI() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final userData = await StorageService.getUserData();
      final userId = userData['id'];
      
      if (userId == null) {
        errorMessage = 'User not logged in';
        isLoading = false;
        notifyListeners();
        return;
      }

      final response = await http.get(Uri.parse('$baseUrl/cart/$userId'));
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _cart = cartModel.fromJson(data);
      } else {
        errorMessage = 'Failed to load cart';
        _cart = cartModel(
          success: false,
          data: Data(items: [], cartSummary: CartSummary(totalItems: 0, totalValue: 0.0)),
        );
      }
    } catch (e) {
      errorMessage = 'Network error: $e';
      _cart = cartModel(
        success: false,
        data: Data(items: [], cartSummary: CartSummary(totalItems: 0, totalValue: 0.0)),
      );
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Add item to cart via API
  Future<bool> addItemToCart(String productId, int quantity) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final userData = await StorageService.getUserData();
      final userId = userData['id'];
      
      if (userId == null) {
        errorMessage = 'User not logged in';
        isLoading = false;
        notifyListeners();
        return false;
      }

      final response = await http.post(
        Uri.parse('$baseUrl/cart'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'userId': userId,
          'productId': productId,
          'quantity': quantity,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        await fetchCartFromAPI(); // Refresh cart
        return true;
      } else {
        final responseData = jsonDecode(response.body);
        errorMessage = responseData['message'] ?? 'Failed to add item to cart';
        return false;
      }
    } catch (e) {
      errorMessage = 'Network error: $e';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Update cart item quantity via API
  Future<bool> updateCartItemQuantity(String cartItemId, int quantity) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final response = await http.patch(
        Uri.parse('$baseUrl/cart/$cartItemId'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'quantity': quantity}),
      );

      if (response.statusCode == 200) {
        await fetchCartFromAPI(); // Refresh cart
        return true;
      } else {
        final responseData = jsonDecode(response.body);
        errorMessage = responseData['message'] ?? 'Failed to update cart item';
        return false;
      }
    } catch (e) {
      errorMessage = 'Network error: $e';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Remove item from cart via API
  Future<bool> removeCartItem(String cartItemId) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final response = await http.delete(Uri.parse('$baseUrl/cart/$cartItemId'));

      if (response.statusCode == 200) {
        await fetchCartFromAPI(); // Refresh cart
        return true;
      } else {
        final responseData = jsonDecode(response.body);
        errorMessage = responseData['message'] ?? 'Failed to remove cart item';
        return false;
      }
    } catch (e) {
      errorMessage = 'Network error: $e';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Clear entire cart via API
  Future<bool> clearCartAPI() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final userData = await StorageService.getUserData();
      final userId = userData['id'];
      
      if (userId == null) {
        errorMessage = 'User not logged in';
        isLoading = false;
        notifyListeners();
        return false;
      }

      final response = await http.delete(Uri.parse('$baseUrl/cart/clear/$userId'));

      if (response.statusCode == 200) {
        _cart = cartModel(
          success: true,
          data: Data(items: [], cartSummary: CartSummary(totalItems: 0, totalValue: 0.0)),
        );
        notifyListeners();
        return true;
      } else {
        final responseData = jsonDecode(response.body);
        errorMessage = responseData['message'] ?? 'Failed to clear cart';
        return false;
      }
    } catch (e) {
      errorMessage = 'Network error: $e';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Legacy methods for backward compatibility
  void addItem(Items item) {
    if (item.productId?.sId != null) {
      addItemToCart(item.productId!.sId!, item.quantity ?? 1);
    }
  }

  void removeItem(String itemId) {
    removeCartItem(itemId);
  }

  void updateItemQuantity(String itemId, int newQuantity) {
    if (newQuantity < 1) {
      removeCartItem(itemId);
    } else {
      updateCartItemQuantity(itemId, newQuantity);
    }
  }

  void clearCart() {
    clearCartAPI();
  }
}
