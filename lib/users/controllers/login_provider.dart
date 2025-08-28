import 'dart:convert';

import 'package:ecommerce_app/users/models/login_model.dart';
import 'package:ecommerce_app/constant/constant.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart ' as http;
import 'package:ecommerce_app/service/StorageService.dart';
import 'package:ecommerce_app/Admin/pages/admin_navigation.dart';
import 'package:ecommerce_app/users/widgets/navigation_bar.dart';

class LoginProvider extends ChangeNotifier {
  String? _email;
  String? _password;
  loginModel? user;
  bool isloading = false;

  String get email => _email!;
  String get password => _password!;

  getEmail(String email) {
    _email = email;
    notifyListeners();
  }

  getPassword(String password) {
    _password = password;
    notifyListeners();
  }

  Future<void> login(BuildContext context) async {
    isloading = true;
    notifyListeners();
    var data = {"email": email, "password": password};
    var url = Uri.parse('$baseUrl/login');
    var response = await http.post(url,
        body: jsonEncode(data), headers: {"content-type": "application/json"});
    print(response.body);
    if (response.statusCode == 200) {
      var decodedate = jsonDecode(response.body);
      user = loginModel.fromJson(decodedate);
      // Save user data to device
      final userData = decodedate['user'];
      await StorageService.saveUserData(
        token: decodedate['token'],
        isLogin: true,
        id: userData['id'],
        fullname: userData['fullname'],
        phone: userData['phone'],
        email: userData['email'],
        role: userData['role'],
      );
      // Redirect based on role
      if (userData['role'] == 'admin') {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => AdminNavigation()),
          (route) => false,
        );
      } else {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => NavigationBarScreen()),
          (route) => false,
        );
      }
    } else {
      print(response.body);
    }
    isloading = false;
    notifyListeners();
  }
}