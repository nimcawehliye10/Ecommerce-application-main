import 'dart:convert';
import 'package:ecommerce_app/users/pages/details_page.dart';
import 'package:ecommerce_app/users/pages/login.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:ecommerce_app/users/models/products_model.dart';
import 'package:ecommerce_app/constant/constant.dart';
import 'package:ecommerce_app/users/pages/all_products_screen.dart';
import 'package:ecommerce_app/users/controllers/cart_provider.dart';
import 'package:ecommerce_app/users/controllers/product_provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ProductProviders>(
      create: (_) => ProductProviders()..fetchProducts(),
      child: Consumer<ProductProviders>(
        builder: (context, productProvider, _) {
          final products = productProvider.products;
          final isLoading = productProvider.isLoading;
          final isError = productProvider.hasError;
          final errorMessage = productProvider.errorMessage;
          return Scaffold(
            body: SingleChildScrollView(
              physics: AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Section
                  Container(
                    width: double.infinity,
                    height: 240,
                    decoration: BoxDecoration(
                      color: Color(0xff241f59),
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                              left: 15.0, right: 15, top: 70),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconButton(
                                onPressed: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => Loginpage(),
                                  ),
                                ),
                                icon: Icon(
                                  Icons.person_3_rounded,
                                  size: 35,
                                  color: Colors.white,
                                ),
                              ),
                              Column(
                                children: [
                                  Text(
                                    "Hi Customer",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    "Somali Mogadishu",
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.9),
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                              CircleAvatar(
                                backgroundColor: Colors.white.withOpacity(0.30),
                                child: const Icon(
                                  Icons.notifications,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 45,
                        ),
                        // Search Bar Section
                        Container(
                          width: 375,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(32),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 12.0),
                            child: TextFormField(
                              decoration: InputDecoration(
                                prefixIcon: Icon(Icons.search),
                                labelText: 'Search anything',
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: 14),
                                border: InputBorder.none,
                              ),
                              keyboardType: TextInputType.text,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Categories Section
                  const SizedBox(
                    height: 20,
                  ),
                  const Padding(
                    padding: const EdgeInsets.only(left: 15.0, right: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Categories',
                          style: TextStyle(
                              fontSize: 17, fontWeight: FontWeight.bold),
                        ),
                        Text('see all')
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          chips(
                              title: "All",
                              icon: Icons.category,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => AllProductsScreen()),
                                );
                              }),
                          chips(title: "Computer", icon: Icons.male),
                          chips(title: "Smart Phones", icon: Icons.female),
                          chips(title: "headPhones", icon: Icons.child_care),
                          chips(
                              title: "airpord",
                              icon: Icons.baby_changing_station),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: Text(
                      "Top Products",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  // Loading State
                  if (isLoading) Center(child: CircularProgressIndicator()),
                  // Error State
                  if (isError) Center(child: Text('Error: $errorMessage')),
                  // Product Grid Section
                  if (!isLoading && !isError)
                    SizedBox(
                      height: 500, // Adjust height as needed
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: GridView.builder(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 15,
                            mainAxisSpacing: 15,
                            mainAxisExtent: 200,
                          ),
                          itemCount: products.length,
                          itemBuilder: (context, index) {
                            var product = products[index];
                            return GestureDetector(
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => DetailPage(
                                    imgurl: product.images?.isNotEmpty == true
                                        ? baseUrlUploads +
                                            (product.images?.first.url ??
                                                'default.jpg')
                                        : baseUrlUploads + 'default.jpg',
                                    name: product.title ?? 'No name available',
                                    price: product.price ?? 0.0,
                                    longDescription: product.description ??
                                        'No description available',
                                    productId: product.sId ?? '',
                                  ),
                                ),
                              ),
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.3),
                                      blurRadius: 6,
                                      offset: Offset(2, 4),
                                    )
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // 🖼 Product Image
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.network(
                                        product.images?.isNotEmpty == true
                                            ? baseUrlUploads +
                                                (product.images?.first.url ??
                                                    'default.jpg')
                                            : baseUrlUploads + 'default.jpg',
                                        height: 120,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                          return Image.asset(
                                            'images/1.png',
                                            height: 120,
                                            width: double.infinity,
                                            fit: BoxFit.cover,
                                          );
                                        },
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    // 💸 Old & Last Price
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          '${product.title ?? 'N/A'}',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 16,
                                          ),
                                        ),
                                        RatingBar.builder(
                                            initialRating: 3,
                                            minRating: 1,
                                            allowHalfRating: true,
                                            itemSize: 15,
                                            direction: Axis.horizontal,
                                            itemBuilder: (context, _) => Icon(
                                                  Icons.star,
                                                  color: Colors.amber,
                                                ),
                                            onRatingUpdate: (rating) {})
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    // ⭐ Rating
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          '\$${product.price ?? 'N/A'}',
                                          style: TextStyle(
                                            decoration:
                                                TextDecoration.lineThrough,
                                            color: Colors.red,
                                            fontSize: 14,
                                          ),
                                        ),
                                        Text(
                                          '\$${product.price ?? 'N/A'}',
                                          style: TextStyle(
                                            color: Colors.green,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                          ),
                                        ),
                                        // IconButton(
                                        //   icon: Icon(Icons.add_shopping_cart,
                                        //       color: Color(0xff241f59)),
                                        //   onPressed: () async {
                                        //     final cartProvider =
                                        //         Provider.of<CartProvider>(
                                        //             context,
                                        //             listen: false);
                                        //     final success = await cartProvider
                                        //         .addItemToCart(
                                        //             product.sId ?? '', 1);
                                        //     ScaffoldMessenger.of(context)
                                        //         .showSnackBar(
                                        //       SnackBar(
                                        //         content: Text(success
                                        //             ? 'Added to cart!'
                                        //             : (cartProvider
                                        //                     .errorMessage ??
                                        //                 'Failed to add to cart')),
                                        //         backgroundColor: success
                                        //             ? Colors.green
                                        //             : Colors.red,
                                        //       ),
                                        //     );
                                        //   },
                                        // ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// Category Chip Widget
Widget chips(
    {required String title, required IconData icon, VoidCallback? onTap}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 8.0),
    child: GestureDetector(
      onTap: onTap,
      child: Chip(
        avatar: Icon(icon, size: 18),
        label: Text(title),
        backgroundColor: Colors.white,
        clipBehavior: Clip.none,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
  );
}
