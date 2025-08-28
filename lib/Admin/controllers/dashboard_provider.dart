import 'dart:convert';

import 'package:ecommerce_app/constant/constant.dart';
import 'package:ecommerce_app/users/models/login_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class DashboardProvider extends ChangeNotifier {
  List<loginModel> allusers = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> fetchUsers() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    
    try {
      var response = await http.get(Uri.parse(baseUrl + "/users"));
      if (response.statusCode == 200) {
        var jsonData = jsonDecode(response.body);
        allusers.clear(); // Clear previous data
        for (var element in jsonData) {
          allusers.add(loginModel.fromJson(element));
        }
      } else {
        errorMessage = "Error occurred getting allUsers: ${response.statusCode}";
        print("Error occurred getting allUsers: ${response.statusCode}");
      }
    } catch (error) {
      errorMessage = "Error occurred: $error";
      print("Error occurred: $error");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchproducts() async {
    try {
      var response = await http.get(Uri.parse(baseUrl + "/products"));
      if (response.statusCode == 200) {
        var jsonData = jsonDecode(response.body);
      } else {
        print("Error occurred getting products: ${response.statusCode}");
      }
    } catch (error) {
      print("Error occurred: $error");
    }
  }
}
