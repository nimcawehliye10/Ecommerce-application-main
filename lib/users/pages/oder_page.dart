import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ecommerce_app/users/controllers/cart_provider.dart';
import 'package:ecommerce_app/service/StorageService.dart';

class OrderPageScreen extends StatefulWidget {
  final List cartItems;
  const OrderPageScreen({super.key, required this.cartItems});

  @override
  State<OrderPageScreen> createState() => OorderPageScreenState();
}

class OorderPageScreenState extends State<OrderPageScreen> {
  String paymentMethod = 'CASH';
  bool isPlacingOrder = false;

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context, listen: false);
    double total = 0.0;
    for (var item in widget.cartItems) {
      final price = item.productId?.price ?? 0.0;
      final quantity = item.quantity ?? 0;
      total += price * quantity;
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order page'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Order Summary', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: widget.cartItems.length,
                itemBuilder: (context, index) {
                  final item = widget.cartItems[index];
                  return ListTile(
                    title: Text(item.productId?.title ?? 'Unknown'),
                    subtitle: Text('Quantity: ${item.quantity}'),
                    trailing: Text('Total: \$${((item.productId?.price ?? 0.0) * (item.quantity ?? 0)).toStringAsFixed(2)}'),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Text('Total: \$${total.toStringAsFixed(2)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            const Text('Select Payment Method:', style: TextStyle(fontSize: 16)),
            Row(
              children: [
                Radio<String>(
                  value: 'CASH',
                  groupValue: paymentMethod,
                  onChanged: (val) {
                    setState(() {
                      paymentMethod = val!;
                    });
                  },
                ),
                const Text('CASH'),
                Radio<String>(
                  value: 'EVCPLUS',
                  groupValue: paymentMethod,
                  onChanged: (val) {
                    setState(() {
                      paymentMethod = val!;
                    });
                  },
                ),
                const Text('EVCPLUS'),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: isPlacingOrder ? null : () async {
                  setState(() { isPlacingOrder = true; });
                  // Prepare order data (simulate API call)
                  final userData = await StorageService.getUserData();
                  final userId = userData['id'];
                  final products = widget.cartItems.map((item) => {
                    'productId': item.productId?.sId,
                    'quantity': item.quantity,
                  }).toList();
                  // TODO: Get shipping address from user selection
                  final shippingAddress = 'addressId'; // Placeholder
                  final orderData = {
                    'userId': userId,
                    'shippingAddress': shippingAddress,
                    'products': products,
                    'paymentMethod': paymentMethod,
                    // 'phone': ... (if EVCPLUS, ask for phone)
                  };
                  // TODO: Send orderData to backend
                  await Future.delayed(const Duration(seconds: 2)); // Simulate network
                  // On success:
                  cartProvider.clearCart();
                  if (!mounted) return;
                  setState(() { isPlacingOrder = false; });
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Order placed successfully!')));
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: isPlacingOrder
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text('Place Order', style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}