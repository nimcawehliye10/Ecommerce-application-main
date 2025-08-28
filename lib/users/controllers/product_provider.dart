import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:ecommerce_app/users/models/products_model.dart';
import 'package:ecommerce_app/constant/constant.dart'; // Ensure this path is correct for the base URL

class ProductProviders extends ChangeNotifier {
  List<productModel> _products = [];
  bool _isLoading = false;
  bool _hasError = false;
  String _errorMessage = '';

  List<productModel> get products => _products;
  bool get isLoading => _isLoading;
  bool get hasError => _hasError;
  String get errorMessage => _errorMessage;

  // Function to fetch products
  Future<void> fetchProducts() async {
    _isLoading = true; // Set loading to true when the request starts
    _hasError = false; // Reset error flag
    _errorMessage = ''; // Clear previous error messages

    notifyListeners(); // Notify listeners to rebuild the UI

    try {
      var response = await http.get(Uri.parse('$baseUrl/products'));

      if (response.statusCode == 200) {
        print("API Response: ${response.body}");

        var decodedData = jsonDecode(response.body);
        print("Decoded data: $decodedData");

        if (decodedData['data'] != null && decodedData['data']['products'] is List) {
          final productData = decodedData['data']['products'];
          _products = productData
              .map<productModel>((item) => productModel.fromJson(item as Map<String, dynamic>))
              .toList();
        } else {
          _hasError = true;
          _errorMessage = 'Unexpected API response format';
        }
      } else {
        _hasError = true;
        _errorMessage = 'Failed to load products. Status code: ${response.statusCode}';
      }
    } catch (e) {
      _hasError = true;
      _errorMessage = 'Error fetching products: $e';
    } finally {
      _isLoading = false; // Set loading to false after the request is finished
      notifyListeners(); // Notify listeners to update UI after the data is fetched or error occurs
    }
  }
}
