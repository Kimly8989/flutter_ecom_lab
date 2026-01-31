import 'package:flutter/material.dart';
import 'product_detail_page.dart';
import 'package:e_com/features/cart/cart_data.dart';


class ProductListPage extends StatelessWidget {
  final String category;
  const ProductListPage({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> products = [
      {
        "name": "Classic Denim Jacket",
        "price": 80,
        "image": "assets/images/products/jacket1.jpg",
      },
      {
        "name": "White Casual Shirt",
        "price": 40,
        "image": "assets/images/products/shirt1.jpg",
      },
      {
        "name": "Slim Fit Jeans",
        "price": 65,
        "image": "assets/images/products/pants1.jpg",
      },
      {
        "name": "Running Sneakers",
        "price": 95,
        "image": "assets/images/products/shoes1.jpg",
      },
      {
        "name": "Black Formal Shirt",
        "price": 55,
        "image": "assets/images/products/shirt2.jpg",
      },
      {
        "name": "Cargo Pants",
        "price": 70,
        "image": "assets/images/products/pants2.jpg",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Products"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.65,
          ),
          itemBuilder: (context, index) {
            final product = products[index];

            return Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 6,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                      child: Image.asset(
                        product["image"] as String,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
                  ),

                  Expanded(
                    flex: 4,
                    child: Padding(
                      padding:
                      const EdgeInsets.fromLTRB(12, 8, 12, 8),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            product["name"] as String,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall,
                          ),
                          Text(
                            "\$${product["price"]}",
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(
                            width: double.infinity,
                            height: 32,
                            child: FilledButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        ProductDetailPage(
                                          name:
                                          product["name"] as String,
                                          price:
                                          product["price"] as int,
                                          image:
                                          product["image"] as String,
                                        ),
                                  ),
                                );
                              },
                              child: const Text("View"),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
