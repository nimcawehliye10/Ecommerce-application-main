import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/users_model.dart';
import '../../constant/constant.dart';
import '../../service/StorageService.dart';

class UsersProvider with ChangeNotifier {
  List<AdminUser> _users = [];
  bool _isLoading = false;
  String? _error;

  List<AdminUser> get users => _users;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<String?> _getToken() async {
    final userData = await StorageService.getUserData();
    return userData['token'];
  }

  Future<void> fetchUsers() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final token = await _getToken();
      final response = await http.get(
        Uri.parse('$baseUrl/users'),
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true && data['data'] is List) {
          final List<dynamic> userList = data['data'];
          _users = userList.map((json) => AdminUser.fromJson(json)).toList();
        } else {
          _error = 'Failed to load users: Invalid response';
        }
      } else {
        _error = 'Failed to load users: ${response.body}';
      }
    } catch (e) {
      _error = e.toString();
    }
    _isLoading = false;
    notifyListeners();
  }
  Future<bool> addUser(Map<String, dynamic> userData) async {
    _isLoading = true;
    notifyListeners();
    try {
      final token = await _getToken();
      final response = await http.post(
        Uri.parse('$baseUrl/users'),
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
        body: json.encode(userData),
      );
      final data = json.decode(response.body);
      if ((response.statusCode == 200 || response.statusCode == 201) && data['success'] == true) {
        await fetchUsers();
        return true;
      } else {
        _error = data['message'] ?? 'Failed to add user';
        return false;
      }
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateUser(String id, Map<String, dynamic> userData) async {
    _isLoading = true;
    notifyListeners();
    try {
      final token = await _getToken();
      final response = await http.patch(
        Uri.parse('$baseUrl/users/$id'),
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
        body: json.encode(userData),
      );
      final data = json.decode(response.body);
      if (response.statusCode == 200 && data['success'] == true) {
        await fetchUsers();
        return true;
      } else {
        _error = data['message'] ?? 'Failed to update user';
        return false;
      }
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> deleteUser(String id) async {
    _isLoading = true;
    notifyListeners();
    try {
      final token = await _getToken();
      final response = await http.delete(
        Uri.parse('$baseUrl/users/$id'),
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
      );
      final data = json.decode(response.body);
      if (response.statusCode == 200 && data['success'] == true) {
        _users.removeWhere((user) => user.id == id);
        notifyListeners();
        return true;
      } else {
        _error = data['message'] ?? 'Failed to delete user';
        return false;
      }
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
