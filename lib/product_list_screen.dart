import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'models.dart';
import 'cart_provider.dart';
import 'cart_screen.dart';

class ProductListScreen extends StatelessWidget {
  ProductListScreen({super.key});

  // Dummy Product
  final List<Product> _products = [
    Product(id: 'p1', name: 'Laptop Pro X', price: 15000),
    Product(id: 'p2', name: 'Smartphone Z', price: 8000),
    Product(id: 'p3', name: 'Wireless Mouse', price: 250),
    Product(id: 'p4', name: 'Mechanical Keyboard', price: 1200),
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini E-Commerce'),

        actions: [

          // Icon keranjang
          Stack(
            alignment: Alignment.center,
            children: [

              IconButton(
                icon: const Icon(Icons.shopping_cart),

                onPressed: () {

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CartScreen(),
                    ),
                  );
                },
              ),

              Positioned(
                right: 8,
                top: 8,

                child: Container(
                  padding: const EdgeInsets.all(2),

                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(10),
                  ),

                  constraints: const BoxConstraints(
                    minWidth: 16,
                    minHeight: 16,
                  ),

                  child: Text(

                    // WATCH
                    '${context.watch<CartProvider>().itemCount}',

                    textAlign: TextAlign.center,

                    style: const TextStyle(
                      fontSize: 10,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),

      body: ListView.builder(
        itemCount: _products.length,

        itemBuilder: (context, index) {

          final product = _products[index];

          return ListTile(
            leading: const Icon(Icons.devices, size: 40),

            title: Text(product.name),

            subtitle: Text(
              '\$${product.price.toStringAsFixed(2)}',
            ),

            trailing: ElevatedButton(

              onPressed: () {

                // READ
                context.read<CartProvider>().addToCart(product);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '${product.name} ditambahkan ke keranjang!',
                    ),

                    duration: const Duration(seconds: 1),
                  ),
                );
              },

              child: const Text('Add'),
            ),
          );
        },
      ),
    );
  }
}