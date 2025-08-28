import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/address_model.dart';
import '../../constant/constant.dart';
import '../../service/StorageService.dart';

class AddressProvider extends ChangeNotifier {
  List<AddressModel> addresses = [];
  bool isLoading = false;
  String? errorMessage;

  // Fetch addresses for the current logged-in user
  Future<void> fetchCurrentUserAddresses() async {
    final userData = await StorageService.getUserData();
    final userId = userData['id'];
    if (userId != null) {
      await fetchAddresses(userId);
    } else {
      errorMessage = 'User not logged in';
      notifyListeners();
    }
  }

  // Add address for the current logged-in user
  Future<bool> addAddressForCurrentUser(Map<String, dynamic> addressData) async {
    final userData = await StorageService.getUserData();
    final userId = userData['id'];
    if (userId != null) {
      addressData['userId'] = userId;
      return await addAddress(addressData);
    } else {
      errorMessage = 'User not logged in';
      notifyListeners();
      return false;
    }
  }

  Future<void> fetchAddresses(String userId) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      final userData = await StorageService.getUserData();
      final token = userData['token'] ?? '';
      final response = await http.get(
        Uri.parse('$baseUrl/addresses/user/$userId'),
        headers: {'Authorization': 'Bearer $token'},
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List<dynamic> addressList = data['data']['addresses'] ?? [];
        addresses = addressList.map((e) => AddressModel.fromJson(e)).toList();
      } else {
        errorMessage = 'Failed to load addresses.';
      }
    } catch (e) {
      errorMessage = 'Error: $e';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addAddress(Map<String, dynamic> addressData) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      print('Adding address with data: $addressData'); // Debug log
      final userData = await StorageService.getUserData();
      final token = userData['token'] ?? '';
      final response = await http.post(
        Uri.parse('$baseUrl/addresses'),
        headers: {'Content-Type': 'application/json', 'Authorization': 'Bearer $token'},
        body: jsonEncode(addressData),
      );
      
      print('Response status: ${response.statusCode}'); // Debug log
      print('Response body: ${response.body}'); // Debug log
      
      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = jsonDecode(response.body);
        if (responseData['success'] == true) {
          return true;
        } else {
          errorMessage = responseData['message'] ?? 'Failed to add address.';
          return false;
        }
      } else {
        final responseData = jsonDecode(response.body);
        errorMessage = responseData['message'] ?? 'Failed to add address. Status: ${response.statusCode}';
        return false;
      }
    } catch (e) {
      print('Error adding address: $e'); // Debug log
      errorMessage = 'Network error: $e';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateAddress(String id, Map<String, dynamic> addressData) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      print('Updating address $id with data: $addressData'); // Debug log
      final userData = await StorageService.getUserData();
      final token = userData['token'] ?? '';
      final response = await http.patch(
        Uri.parse('$baseUrl/addresses/$id'),
        headers: {'Content-Type': 'application/json', 'Authorization': 'Bearer $token'},
        body: jsonEncode(addressData),
      );
      
      print('Update response status: ${response.statusCode}'); // Debug log
      print('Update response body: ${response.body}'); // Debug log
      
      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        if (responseData['success'] == true) {
          return true;
        } else {
          errorMessage = responseData['message'] ?? 'Failed to update address.';
          return false;
        }
      } else {
        final responseData = jsonDecode(response.body);
        errorMessage = responseData['message'] ?? 'Failed to update address. Status: ${response.statusCode}';
        return false;
      }
    } catch (e) {
      print('Error updating address: $e'); // Debug log
      errorMessage = 'Network error: $e';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> deleteAddress(String id) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      print('Deleting address: $id'); // Debug log
      final userData = await StorageService.getUserData();
      final token = userData['token'] ?? '';
      final response = await http.delete(
        Uri.parse('$baseUrl/addresses/$id'),
        headers: {'Authorization': 'Bearer $token'},
      );
      
      print('Delete response status: ${response.statusCode}'); // Debug log
      print('Delete response body: ${response.body}'); // Debug log
      
      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        if (responseData['success'] == true) {
          return true;
        } else {
          errorMessage = responseData['message'] ?? 'Failed to delete address.';
          return false;
        }
      } else {
        final responseData = jsonDecode(response.body);
        errorMessage = responseData['message'] ?? 'Failed to delete address. Status: ${response.statusCode}';
        return false;
      }
    } catch (e) {
      print('Error deleting address: $e'); // Debug log
      errorMessage = 'Network error: $e';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> setDefaultAddress(String id) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      print('Setting default address: $id'); // Debug log
      final userData = await StorageService.getUserData();
      final token = userData['token'] ?? '';
      final response = await http.patch(
        Uri.parse('$baseUrl/addresses/$id/set-default'),
        headers: {'Authorization': 'Bearer $token'},
      );
      
      print('Set default response status: ${response.statusCode}'); // Debug log
      print('Set default response body: ${response.body}'); // Debug log
      
      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        if (responseData['success'] == true) {
          return true;
        } else {
          errorMessage = responseData['message'] ?? 'Failed to set default address.';
          return false;
        }
      } else {
        final responseData = jsonDecode(response.body);
        errorMessage = responseData['message'] ?? 'Failed to set default address. Status: ${response.statusCode}';
        return false;
      }
    } catch (e) {
      print('Error setting default address: $e'); // Debug log
      errorMessage = 'Network error: $e';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
} 