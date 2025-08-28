import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart' hide Category;
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:image_picker/image_picker.dart';
import '../models/product_model.dart';
import '../../constant/constant.dart';

class ProductProvider with ChangeNotifier {
  List<Product> _products = [];
  List<Category> _categories = [];
  bool _isLoading = false;
  String? _error;

  List<Product> get products => _products;
  List<Category> get categories => _categories;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Fetch all products
  Future<void> fetchProducts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/products'),
        headers: {'Content-Type': 'application/json'},
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> productList = data['data']['products'];
        _products = productList.map((json) => Product.fromJson(json)).toList();
      } else {
        _error = 'Failed to load products';
      }
    } catch (e) {
      _error = e.toString();
    }
    _isLoading = false;
    notifyListeners();
  }

  // Fetch all categories
  Future<void> fetchCategories() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/categories'),
        headers: {'Content-Type': 'application/json'},
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> categoryList = data['data']['categories'];
        _categories = categoryList.map((json) => Category.fromJson(json)).toList();
      } else {
        _error = 'Failed to load categories';
      }
    } catch (e) {
      _error = e.toString();
    }
    notifyListeners();
  }

  // Create a new product (with image upload) - WORKING VERSION
  Future<bool> createProduct({
    required String title,
    String? description,
    required double price,
    required String categoryId,
    required int stock,
    List<String>? labels,
    List<File>? imageFiles,
    List<XFile>? xImageFiles,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Validation checks
      if (categoryId.isEmpty) {
        _error = 'Category is required';
        return false;
      }

      // Handle both File and XFile inputs
      List<File> finalImageFiles = [];
      if (imageFiles != null && imageFiles.isNotEmpty) {
        finalImageFiles = imageFiles;
      } else if (xImageFiles != null && xImageFiles.isNotEmpty) {
        finalImageFiles = xImageFiles.map((xFile) => File(xFile.path)).toList();
      }

      if (finalImageFiles.isEmpty) {
        _error = 'At least one product image is required';
        return false;
      }

      // Ensure we have labels for all images, default to 'front' if not provided
      List<String> finalLabels = [];
      for (int i = 0; i < finalImageFiles.length; i++) {
        if (labels != null && i < labels.length && labels[i].isNotEmpty) {
          finalLabels.add(labels[i]);
        } else {
          finalLabels.add('front');
        }
      }

      debugPrint('Creating product with ${finalImageFiles.length} images and labels: $finalLabels');

      final uri = Uri.parse('$baseUrl/products');
      final req = http.MultipartRequest('POST', uri)
        ..fields.addAll({
          'title': title,
          'description': description ?? '',
          'price': price.toString(),
          'categoryId': categoryId,
          'stock': stock.toString(),
          'labels': finalLabels.join(','), // comma separated labels
        });

      // Add images to the request with proper content type
      for (int i = 0; i < finalImageFiles.length; i++) {
        final imageFile = finalImageFiles[i];
        
        // Get file extension to determine content type
        String fileName = imageFile.path.toLowerCase();
        String contentType = 'image/jpeg'; // default
        
        if (fileName.endsWith('.png')) {
          contentType = 'image/png';
        } else if (fileName.endsWith('.jpg') || fileName.endsWith('.jpeg')) {
          contentType = 'image/jpeg';
        } else if (fileName.endsWith('.gif')) {
          contentType = 'image/gif';
        } else if (fileName.endsWith('.webp')) {
          contentType = 'image/webp';
        }
        
        debugPrint('Adding image ${i + 1}: ${imageFile.path.split('/').last}, ContentType: $contentType');
        
        req.files.add(await http.MultipartFile.fromPath(
          'images', 
          imageFile.path,
          contentType: MediaType.parse(contentType),
        ));
      }

      final res = await req.send();
      final body = await http.Response.fromStream(res);
      
      debugPrint('Create Product Response Status: ${body.statusCode}');
      debugPrint('Create Product Response Body: ${body.body}');
      
      if (body.statusCode == 200 || body.statusCode == 201) {
        final data = json.decode(body.body);
        if (data['success'] == true) {
          await fetchProducts();
          return true;
        } else {
          _error = data['message'] ?? 'Failed to create product';
          return false;
        }
      } else {
        _error = 'Server error: HTTP ${body.statusCode}';
        return false;
      }
    } catch (e) {
      debugPrint('Exception during createProduct: $e');
      _error = 'Error: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Update a product by slug (with image upload)
  Future<bool> updateProduct({
    required String slug,
    String? title,
    String? description,
    double? price,
    String? categoryId,
    int? stock,
    List<String>? labels,
    List<File>? imageFiles,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      var request = http.MultipartRequest('PATCH', Uri.parse('$baseUrl/products/$slug'));
      
      // Add text fields only if they are provided
      if (title != null) request.fields['title'] = title;
      if (description != null) request.fields['description'] = description;
      if (price != null) request.fields['price'] = price.toString();
      if (categoryId != null) request.fields['categoryId'] = categoryId;
      if (stock != null) request.fields['stock'] = stock.toString();
      
      // Add images with proper content type if provided
      if (imageFiles != null && imageFiles.isNotEmpty) {
        // Ensure we have labels for all images
        List<String> finalLabels = [];
        for (int i = 0; i < imageFiles.length; i++) {
          if (labels != null && i < labels.length && labels[i].isNotEmpty) {
            finalLabels.add(labels[i]);
          } else {
            finalLabels.add('front');
          }
        }
        
        // Add labels as comma-separated string
        request.fields['labels'] = finalLabels.join(',');
        
        // Add images with proper content type
        for (int i = 0; i < imageFiles.length; i++) {
          final imageFile = imageFiles[i];
          String fileName = imageFile.path.toLowerCase();
          String contentType = 'image/jpeg';
          
          if (fileName.endsWith('.png')) {
            contentType = 'image/png';
          } else if (fileName.endsWith('.jpg') || fileName.endsWith('.jpeg')) {
            contentType = 'image/jpeg';
          } else if (fileName.endsWith('.gif')) {
            contentType = 'image/gif';
          } else if (fileName.endsWith('.webp')) {
            contentType = 'image/webp';
          }
          
          request.files.add(await http.MultipartFile.fromPath(
            'images', 
            imageFile.path,
            contentType: MediaType.parse(contentType),
          ));
        }
      }
      
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);
      
      debugPrint('Update Product Response Status: ${response.statusCode}');
      debugPrint('Update Product Response Body: ${response.body}');
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          await fetchProducts();
          return true;
        } else {
          _error = data['message'] ?? 'Failed to update product';
          return false;
        }
      } else {
        _error = 'Server error: HTTP ${response.statusCode}';
        return false;
      }
    } catch (e) {
      debugPrint('Exception during updateProduct: $e');
      _error = 'Error: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Add images to an existing product
  Future<bool> addProductImages({
    required String slug,
    required List<File> imageFiles,
    required List<String> labels,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/products/$slug/images'));
      
      // Ensure we have labels for all images
      List<String> finalLabels = [];
      for (int i = 0; i < imageFiles.length; i++) {
        if (i < labels.length && labels[i].isNotEmpty) {
          finalLabels.add(labels[i]);
        } else {
          finalLabels.add('front');
        }
      }
      
      // Add labels as comma-separated string
      request.fields['labels'] = finalLabels.join(',');
      
      // Add images with proper content type
      for (int i = 0; i < imageFiles.length; i++) {
        final imageFile = imageFiles[i];
        String fileName = imageFile.path.toLowerCase();
        String contentType = 'image/jpeg';
        
        if (fileName.endsWith('.png')) {
          contentType = 'image/png';
        } else if (fileName.endsWith('.jpg') || fileName.endsWith('.jpeg')) {
          contentType = 'image/jpeg';
        } else if (fileName.endsWith('.gif')) {
          contentType = 'image/gif';
        } else if (fileName.endsWith('.webp')) {
          contentType = 'image/webp';
        }
        
        request.files.add(await http.MultipartFile.fromPath(
          'images', 
          imageFile.path,
          contentType: MediaType.parse(contentType),
        ));
      }
      
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);
      
      debugPrint('Add Product Images Response Status: ${response.statusCode}');
      debugPrint('Add Product Images Response Body: ${response.body}');
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          await fetchProducts();
          return true;
        } else {
          _error = data['message'] ?? 'Failed to add product images';
          return false;
        }
      } else {
        _error = 'Server error: HTTP ${response.statusCode}';
        return false;
      }
    } catch (e) {
      debugPrint('Exception during addProductImages: $e');
      _error = 'Error: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Delete a product by slug
  Future<bool> deleteProduct(String slug) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/products/$slug'),
        headers: {'Content-Type': 'application/json'},
      );
      
      debugPrint('Delete Product Response Status: ${response.statusCode}');
      debugPrint('Delete Product Response Body: ${response.body}');
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          _products.removeWhere((product) => product.slug == slug);
          await fetchProducts(); // Refresh the list
          return true;
        } else {
          _error = data['message'] ?? 'Failed to delete product';
          return false;
        }
      } else {
        _error = 'Server error: HTTP ${response.statusCode}';
        return false;
      }
    } catch (e) {
      debugPrint('Exception during deleteProduct: $e');
      _error = 'Error: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Clear error message
  void clearError() {
    _error = null;
    notifyListeners();
  }
}