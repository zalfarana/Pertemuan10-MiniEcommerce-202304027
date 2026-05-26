import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'cart_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Keranjang Belanja'),
      ),

      body: Column(
        children: [

          // List item
          Expanded(

            child: cart.items.isEmpty

                ? const Center(
                    child: Text('Keranjang Anda kosong.'),
                  )

                : ListView.builder(
                    itemCount: cart.items.length,

                    itemBuilder: (context, index) {

                      final cartItem =
                          cart.items.values.toList()[index];

                      final productId =
                          cart.items.keys.toList()[index];

                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),

                        child: ListTile(
                          title: Text(
                            cartItem.product.name,
                          ),

                          subtitle: Text(
                            '\$${cartItem.product.price} x ${cartItem.quantity}',
                          ),

                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,

                            children: [

                              // tombol minus
                              IconButton(
                                icon: const Icon(
                                  Icons.remove_circle_outline,
                                ),

                                onPressed: () {

                                  context
                                      .read<CartProvider>()
                                      .decrementQuantity(productId);
                                },
                              ),

                              Text(
                                '${cartItem.quantity}',

                                style: const TextStyle(
                                  fontSize: 16,
                                ),
                              ),

                              // tombol plus
                              IconButton(
                                icon: const Icon(
                                  Icons.add_circle_outline,
                                ),

                                onPressed: () {

                                  context
                                      .read<CartProvider>()
                                      .addToCart(cartItem.product);
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),

          // Total + checkout
          Container(
            padding: const EdgeInsets.all(20),

            decoration: BoxDecoration(
              color: Colors.white,

              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 1,
                  blurRadius: 5,
                  offset: const Offset(0, -3),
                ),
              ],
            ),

            child: Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,

              children: [

                Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    const Text(
                      'Total Harga:',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),

                    Text(
                      '\$${cart.totalPrice.toStringAsFixed(2)}',

                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                ElevatedButton(

                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                  ),

                  onPressed: cart.items.isEmpty

                      ? null

                      : () {

                          context
                              .read<CartProvider>()
                              .clearCart();

                          ScaffoldMessenger.of(context)
                              .showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Checkout Berhasil!',
                              ),
                              backgroundColor: Colors.green,
                            ),
                          );

                          Navigator.pop(context);
                        },

                  child: const Text(
                    'CHECKOUT',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}