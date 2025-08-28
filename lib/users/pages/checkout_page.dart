import 'package:flutter/material.dart';
import '../../service/StorageService.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../constant/constant.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  Map<String, dynamic>? orderData;
  bool isLoadingOrder = true;
  String? orderError;

  @override
  void initState() {
    super.initState();
    _fetchUserOrder();
  }

  Future<void> _fetchUserOrder() async {
    setState(() {
      isLoadingOrder = true;
      orderError = null;
    });
    try {
      final userData = await StorageService.getUserData();
      final userId = userData['id'];
      if (userId == null) {
        setState(() {
          orderError = 'User not logged in.';
          isLoadingOrder = false;
        });
        return;
      }
      final response = await http.get(Uri.parse('$baseUrl/orders/$userId'));
      print(response);
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success'] == true && data['data'] != null && data['data']['order'] != null) {
          setState(() {
            orderData = data['data']['order'];
            isLoadingOrder = false;
          });
        } else {
          setState(() {
            orderError = 'No order found for this user.';
            isLoadingOrder = false;
          });
        }
      } else {
        setState(() {
          orderError = 'Failed to fetch order.';
          isLoadingOrder = false;
        });
      }
    } catch (e) {
      setState(() {
        orderError = 'Error fetching order: $e';
        isLoadingOrder = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Order', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xff241f59),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: isLoadingOrder
          ? const Center(child: CircularProgressIndicator())
          : orderError != null
              ? Center(child: Text(orderError!))
              : _buildOrderDetailsSection(),
    );
  }

  Widget _buildOrderDetailsSection() {
    if (orderData == null) return const Center(child: Text('No order data.'));
    final products = orderData!['products'] as List<dynamic>? ?? [];
    final shippingAddress = orderData!['shippingAddress'] as Map<String, dynamic>?;
    final user = orderData!['userId'] as Map<String, dynamic>?;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Order ID: ${orderData!['_id']}', style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          if (user != null) ...[
            Text('Customer: ${user['fullname']}'),
            Text('Email: ${user['email']}'),
          ],
          const SizedBox(height: 16),
          const Text('Products:', style: TextStyle(fontWeight: FontWeight.bold)),
          ...products.map((item) {
            final product = item['productId'] ?? {};
            return ListTile(
              leading: product['images'] != null && product['images'].isNotEmpty
                  ? Image.network(
                      baseUrl + (product['images'][0]['url'] ?? ''),
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    )
                  : const SizedBox(width: 50, height: 50),
              title: Text(product['title'] ?? 'No title'),
              subtitle: Text('Quantity: ${item['quantity']}'),
              trailing: Text('\$${item['price']}'),
            );
          }).toList(),
          const SizedBox(height: 16),
          if (shippingAddress != null) ...[
            const Text('Shipping Address:', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('${shippingAddress['street']}, ${shippingAddress['city']}, ${shippingAddress['state']}, ${shippingAddress['country']}'),
            Text('Zip: ${shippingAddress['zipCode']}'),
          ],
          const SizedBox(height: 16),
          Text('Total Price: \$${orderData!['totalPrice']}', style: const TextStyle(fontWeight: FontWeight.bold)),
          Text('Payment Status: ${orderData!['paymentStatus']}'),
          Text('Payment Method: ${orderData!['paymentMethod']}'),
          Text('Created At: ${orderData!['createdAt']}'),
        ],
      ),
    );
  }
}