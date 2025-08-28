import 'dart:convert';

import 'package:ecommerce_app/users/pages/home_page.dart';
import 'package:ecommerce_app/constant/constant.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class RegisterProvider extends ChangeNotifier {
  bool isloading = false;
  String? _name;
  String? _email;
  String? _password;
  String? _phone;

  String get name => _name ?? '';
  String get email => _email ?? '';
  String get phone => _phone ?? '';
  String get password => _password ?? '';

  getName(String name) {
    _name = name;
    notifyListeners();
  }

  getEmail(String email) {
    _email = email;
    notifyListeners();
  }

  getPhone(String phone) {
    _phone = phone;
    notifyListeners();
  }

  getPassword(String password) {
    _password = password;
    notifyListeners();
  }

  Future<void> register(BuildContext context) async {
    isloading = true;
    notifyListeners();
    try {
      var data = <String, dynamic>{
        "fullname": name,
        "email": email,
        "phone": phone,
        "password": password,
      };

      print(data);
      var response = await http.post(
        Uri.parse(baseUrl+"/users"),
        body: jsonEncode(data),
        headers: {"content-type": "application/json"},
      );
      print(response.body);
      if (response.statusCode == 201) {
        print("Statuscode : ${response.statusCode}");
        isloading = false;
        notifyListeners();
        print("Successfully registered");
        Navigator.push(context, MaterialPageRoute(builder: (_) => HomePage()));
      } else {
        isloading = false;
        notifyListeners();
        print("Failed to register");
      }
    } catch (error) {
      print("server error : ${error}");
    }
  }
}
