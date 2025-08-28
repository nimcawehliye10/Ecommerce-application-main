import 'package:ecommerce_app/users/controllers/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ecommerce_app/users/pages/new_checkout_page.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  double delivery = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Provider.of<CartProvider>(context, listen: false).fetchCartFromAPI();
    });
  }

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final cartItems = cartProvider.cart.data?.items ?? [];
    final isLoading = cartProvider.isLoading;
    final errorMessage = cartProvider.errorMessage;
    
    // Calculate subtotal from cart provider
    double subtotal = 0.0;
    var rawTotalValue = cartProvider.cart.data?.cartSummary?.totalValue;
    if (rawTotalValue != null) {
      if (rawTotalValue is int) {
        subtotal = rawTotalValue.toDouble();
      } else if (rawTotalValue is double) {
        subtotal = rawTotalValue;
      }
    }
    double delivery = this.delivery.toDouble();
    
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Carts List',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Color(0xff241f59),
      ),
      backgroundColor: const Color(0xFFF5F5F5),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
              ? Center(child: Text(errorMessage, style: TextStyle(color: Colors.red)))
              : Column(
                  children: [
                    // Top AppBar
                    const SizedBox(height: 40),

                    // Cart Items
                    Expanded(
                      child: cartItems.isEmpty 
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey),
                              SizedBox(height: 16),
                              Text(
                                'Your cart is empty',
                                style: TextStyle(fontSize: 18, color: Colors.grey),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: cartItems.length,
                        itemBuilder: (context, index) {
                          var item = cartItems[index];
                          var productImage = item.productId?.images?.isNotEmpty == true 
                              ? item.productId!.images![0].url 
                              : 'images/1.png';
                          // Robustly cast price to double
                          double productPrice = 0.0;
                          var rawPrice = item.productId?.price;
                          if (rawPrice != null) {
                            if (rawPrice is int) {
                              productPrice = rawPrice.toDouble();
                            } else if (rawPrice is double) {
                              productPrice = rawPrice;
                            }
                          }
                          // Robustly cast quantity to int
                          int quantity = 0;
                          var rawQuantity = item.quantity;
                          if (rawQuantity != null) {
                            if (rawQuantity is int) {
                              quantity = rawQuantity;
                            } else if (rawQuantity is double) {
                              quantity = rawQuantity.toInt();
                            }
                          }
                          
                          return Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                // Image
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: productImage != null && productImage.toString().startsWith('http') 
                                    ? Image.network(
                                        productImage.toString(),
                                        width: 60,
                                        height: 60,
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stackTrace) {
                                          print("Error loading cart image: $error");
                                          return Image.asset(
                                            'images/1.png',
                                            width: 60,
                                            height: 60,
                                            fit: BoxFit.cover,
                                          );
                                        },
                                      )
                                    : Image.asset(
                                        'images/1.png',
                                        width: 60,
                                        height: 60,
                                        fit: BoxFit.cover,
                                      ),
                                ),
                                const SizedBox(width: 12),
                                // Info
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(item.productId?.title ?? 'Unknown',
                                          style: const TextStyle(
                                              fontSize: 16, fontWeight: FontWeight.bold)),
                                      const SizedBox(height: 4),
                                      Text("\$${productPrice.toStringAsFixed(2)}"),
                                    ],
                                  ),
                                ),
                                // Quantity and Total
                                Row(
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        if (quantity > 1) {
                                          // Update quantity using the provider method
                                          cartProvider.updateItemQuantity(item.sId ?? '', quantity - 1);
                                        } else {
                                          // Remove item if quantity becomes 0
                                          cartProvider.removeItem(item.sId ?? '');
                                        }
                                      },
                                      child: const Icon(Icons.remove_circle_outline),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 8),
                                      child: Text(quantity.toString().padLeft(2, '0')),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        // Update quantity using the provider method
                                        cartProvider.updateItemQuantity(item.sId ?? '', quantity + 1);
                                      },
                                      child: const Icon(Icons.add_circle_outline),
                                    ),
                                  ],
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  "\$${(productPrice * quantity).toStringAsFixed(2)}",
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),

                    const Divider(),

                    // Subtotal, Delivery, Total
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
                      child: Column(
                        children: [
                          summaryRow("Subtotal", subtotal),
                          summaryRow("Delivery", delivery),
                          const SizedBox(height: 8),
                          summaryRow("Total", subtotal + delivery, isTotal: true),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Checkout Button
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
                      child: SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: cartItems.isEmpty ? null : () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => NewCheckoutPage(cartItems: cartItems),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xff241f59),
                            disabledBackgroundColor: Colors.grey,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: const Text(
                            "CHECKOUT",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
    );
  }

  Widget summaryRow(String title, double amount, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: isTotal ? 18 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            "\$${amount.toStringAsFixed(2)}",
            style: TextStyle(
              fontSize: isTotal ? 18 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
