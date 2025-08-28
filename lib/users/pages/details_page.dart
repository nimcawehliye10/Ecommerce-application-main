import 'package:ecommerce_app/users/controllers/cart_provider.dart';
import 'package:ecommerce_app/users/models/cartModel.dart';
import 'package:ecommerce_app/users/pages/cart_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({
    super.key,
    required this.imgurl,
    required this.name,
    required this.price,
    required this.longDescription,
    required this.productId, // Add productId
  });

  final name;
  final imgurl;
  final price;
  final longDescription;
  final String productId; // Add productId

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    
    return Scaffold(
      backgroundColor: Color(0xff241f59),
      // soft yellow background
      body: SafeArea(
        child: Column(
          children: [
            // Top Section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.arrow_back, size: 28, color: Colors.white),
                  ),
                  const Text(
                    "Product Details",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  Icon(Icons.favorite_border, size: 28, color: Colors.white),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // Product Image
            Center(
              child: imgurl != null && imgurl.toString().startsWith('http')
                  ? Image.network(
                      imgurl,
                      height: 160,
                      errorBuilder: (context, error, stackTrace) {
                        print("Error loading image: $error");
                        return Image.asset(
                          "images/1.png",
                          height: 160,
                        );
                      },
                    )
                  : Image.asset(
                      "images/1.png", // replace with your image
                      height: 160,
                    ),
            ),

            const SizedBox(height: 10),

            // Thumbnail List
            SizedBox(
              height: 70,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: List.generate(4, (index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: CircleAvatar(
                      radius: 32,
                      backgroundColor: Colors.grey,
                      child: Image.asset('images/1.png', height: 40),
                    ),
                  );
                }),
              ),
            ),

            const SizedBox(height: 10),

            // Product Info Section
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title and Rating
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          name,
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.orange, size: 20),
                            SizedBox(width: 4),
                            Text("4.5"),
                          ],
                        )
                      ],
                    ),

                    const SizedBox(height: 10),

                    // Price
                    Text(
                      "\$${price.toString()}",
                      style: TextStyle(fontSize: 22),
                    ),

                    const SizedBox(height: 15),

                    // Product Details
                    const Text(
                      "Description",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      longDescription,
                      style: TextStyle(color: Colors.grey),
                    ),

                    const SizedBox(height: 16),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
      bottomNavigationBar: // Add to Cart Row
          Container(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
          child: Row(
            children: [
              const SizedBox(width: 5),
              Expanded(
                child: SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xff241f59),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () async {
                      final cartProvider = Provider.of<CartProvider>(context, listen: false);
                      final success = await cartProvider.addItemToCart(productId, 1);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(success ? 'Added to cart!' : (cartProvider.errorMessage ?? 'Failed to add to cart')),
                          backgroundColor: success ? Colors.green : Colors.red,
                        ),
                      );
                    },
                    child: const Text(
                      "Add to cart",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
