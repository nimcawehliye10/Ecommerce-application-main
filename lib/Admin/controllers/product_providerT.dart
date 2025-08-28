import 'dart:convert';
import 'package:ecommerce_app/Admin/models/product_modelT.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import '../../constant/constant.dart';

class ProductProvidert with ChangeNotifier {
  List<ProductModelt> products = [];
  List<Map<String, dynamic>> categories = [];

  Future<void> fetchProducts() async {
    try {
      final res = await http.get(Uri.parse('$baseUrl/products'));
      if (res.statusCode == 200) {
        final body = json.decode(res.body);
        if (body['success']) {
          products = (body['data']['products'] as List)
              .map((p) => ProductModelt.fromJson(p))
              .toList();
          debugPrint('Fetched ${products.length} products successfully.');
          notifyListeners();
        } else {
          debugPrint('Fetch products failed: ${body['message']}');
          throw Exception(body['message']);
        }
      } else {
        debugPrint('Fetch products error: HTTP ${res.statusCode}');
        throw Exception('Error fetching products');
      }
    } catch (e) {
      debugPrint('Exception in fetchProducts: $e');
      rethrow;
    }
  }

  Future<void> createProduct({
    required String title,
    required String description,
    required double price,
    required String categoryId,
    required int stock,
    required List<XFile> images,
    required List<String> labels,
  }) async {
    if (images.isEmpty) {
      debugPrint('Error: At least one image is required.');
      throw Exception('At least one image is required.');
    }

    // CRITICAL: Ensure we have EXACTLY the same number of labels as images
    // This prevents the backend from getting undefined values
    List<String> finalLabels = [];
    for (int i = 0; i < images.length; i++) {
      if (i < labels.length && labels[i].isNotEmpty) {
        finalLabels.add(labels[i]);
      } else {
        finalLabels.add('front'); // Always provide a valid label
      }
    }

    // Double-check: Ensure finalLabels has exactly the same length as images
    while (finalLabels.length < images.length) {
      finalLabels.add('front');
    }
    
    // Trim to exact length if somehow longer
    if (finalLabels.length > images.length) {
      finalLabels = finalLabels.sublist(0, images.length);
    }

    debugPrint('Images count: ${images.length}');
    debugPrint('Labels count: ${finalLabels.length}');
    debugPrint('Final labels: $finalLabels');

    final uri = Uri.parse('$baseUrl/products');
    final req = http.MultipartRequest('POST', uri)
      ..fields.addAll({
        'title': title,
        'description': description,
        'price': price.toString(),
        'categoryId': categoryId,
        'stock': stock.toString(),
        'labels': finalLabels.join(','), // comma separated labels
      });
    // Add images to the request
    for (final img in images) {
      req.files.add(await http.MultipartFile.fromPath('images', img.path));
    }

    try {
      final res = await req.send();
      final body = await http.Response.fromStream(res);

      debugPrint('Create Product Response Status: ${body.statusCode}');
      debugPrint('Create Product Response Body: ${body.body}');

      // Check if response is successful first
      if (body.statusCode != 200 && body.statusCode != 201) {
        throw Exception(
            'Server error: HTTP ${body.statusCode}. Response: ${body.body}');
      }

      // Check if response body is JSON
      if (!body.body.trim().startsWith('{') &&
          !body.body.trim().startsWith('[')) {
        throw Exception(
            'Server returned HTML instead of JSON. Check if API endpoint exists. Response: ${body.body.substring(0, 200)}...');
      }

      final data = json.decode(body.body);

      if (data['success'] == true) {
        debugPrint('Product created successfully.');
        await fetchProducts();
      } else {
        throw Exception(data['message'] ?? 'Failed to create product');
      }
    } catch (e) {
      debugPrint('Exception during createProduct: $e');
      if (e.toString().contains('FormatException')) {
        throw Exception(
            'Server returned invalid response. The API might be down or the endpoint might not exist.');
      }
      rethrow;
    }
  }

  Future<void> fetchCategories() async {
    try {
      final res = await http.get(Uri.parse('$baseUrl/categories'));
      if (res.statusCode == 200) {
        final body = json.decode(res.body);
        if (body['success']) {
          categories = (body['data']['categories'] as List)
              .map((c) => {
                    '_id': c['_id'],
                    'name': c['name'],
                  })
              .toList();
          debugPrint('Fetched ${categories.length} categories successfully.');
          notifyListeners();
        } else {
          debugPrint('Fetch categories failed: ${body['message']}');
          throw Exception(body['message']);
        }
      } else {
        debugPrint('Fetch categories error: HTTP ${res.statusCode}');
        throw Exception('Error fetching categories');
      }
    } catch (e) {
      debugPrint('Exception in fetchCategories: $e');
      rethrow;
    }
  }
}
