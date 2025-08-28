import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ecommerce_app/users/controllers/product_provider.dart';
import 'package:ecommerce_app/users/models/products_model.dart';
import 'package:ecommerce_app/users/controllers/cart_provider.dart';
import 'package:ecommerce_app/users/models/cartModel.dart';
import 'details_page.dart';

class AllProductsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductProviders()..fetchProducts()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: Text('All Products'),
        ),
        body: Consumer2<ProductProviders, CartProvider>(
          builder: (context, provider, cartProvider, child) {
            if (provider.isLoading) {
              return Center(child: CircularProgressIndicator());
            } else if (provider.hasError) {
              return Center(child: Text('Error: ${provider.errorMessage}'));
            } else if (provider.products.isEmpty) {
              return Center(child: Text('No products found.'));
            }
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  mainAxisExtent: 260,
                ),
                itemCount: provider.products.length,
                itemBuilder: (context, index) {
                  var product = provider.products[index];
                  bool inCart = cartProvider.cart.data?.items?.any((item) => item.productId?.sId == product.sId) ?? false;
                  return GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailPage(
                          imgurl: product.images?.isNotEmpty == true
                              ? product.images?.first.url ?? 'default_image_url'
                              : 'default_image_url',
                          name: product.title ?? 'No name available',
                          price: product.price ?? 0.0,
                          longDescription: product.description ?? 'No description available',
                          productId: product.sId ?? '', // Pass productId
                        ),
                      ),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.07),
                            blurRadius: 16,
                            offset: Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(20),
                                  topRight: Radius.circular(20),
                                ),
                                child: Image.network(
                                  product.images?.first.url ?? 'images/disc.png',
                                  height: 120,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Image.asset(
                                      'images/1.png',
                                      height: 120,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    );
                                  },
                                ),
                              ),
                              Positioned(
                                top: 8,
                                right: 8,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.8),
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black12,
                                        blurRadius: 4,
                                      ),
                                    ],
                                  ),
                                  child: IconButton(
                                    icon: Icon(Icons.favorite_border, color: Colors.pinkAccent),
                                    onPressed: () {},
                                    splashRadius: 20,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            child: Text(
                              product.title ?? 'N/A',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Color(0xff241f59),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              product.description ?? '',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                            ),
                          ),
                          Spacer(),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '\$${product.price?.toStringAsFixed(2) ?? 'N/A'}',
                                      style: TextStyle(
                                        color: Colors.green[700],
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Text(
                                      '\$${product.price?.toStringAsFixed(2) ?? 'N/A'}',
                                      style: TextStyle(
                                        decoration: TextDecoration.lineThrough,
                                        color: Colors.red[300],
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                                Material(
                                  color: inCart ? Colors.green[50] : Color(0xff241f59),
                                  borderRadius: BorderRadius.circular(12),
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(12),
                                    onTap: () async {
                                      if (inCart) {
                                        var item = cartProvider.cart.data?.items?.firstWhere((item) => item.productId?.sId == product.sId);
                                        if (item != null) {
                                          await cartProvider.removeCartItem(item.sId ?? '');
                                        }
                                      } else {
                                        final success = await cartProvider.addItemToCart(product.sId ?? '', 1);
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text(success ? 'Added to cart!' : (cartProvider.errorMessage ?? 'Failed to add to cart')),
                                            backgroundColor: success ? Colors.green : Colors.red,
                                          ),
                                        );
                                      }
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Icon(
                                        inCart ? Icons.check : Icons.add,
                                        color: inCart ? Colors.green : Colors.white,
                                        size: 28,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 8),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
} 