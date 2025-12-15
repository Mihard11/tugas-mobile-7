import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/cart_provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({Key? key}) : super(key: key);

  final List<Map<String, dynamic>> sampleProducts = const [
    {'id': 'p1', 'title': 'Baju', 'price': 150000.0},
    {'id': 'p2', 'title': 'Celana', 'price': 120000.0},
    {'id': 'p3', 'title': 'Sepatu', 'price': 250000.0},
    {'id': 'p4', 'title': 'Topi', 'price': 50000.0},
  ];

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Keranjang Belanja'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_forever),
            onPressed: () {
              cart.clear();
            },
            tooltip: 'Hapus Semua',
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            child: Text(
              'Total: Rp ${cart.totalAmount.toStringAsFixed(0)}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: cart.items.length,
              itemBuilder: (ctx, i) {
                String key = cart.items.keys.toList()[i];
                final item = cart.items[key]!;

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ListTile(
                    title: Text(item.title),
                    subtitle: Text(
                      'Jumlah: ${item.quantity} | Harga: Rp ${item.price.toStringAsFixed(0)}',
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        cart.removeItem(key);
                      },
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(
            height: 120,
            child: GridView.builder(
              scrollDirection: Axis.horizontal,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                mainAxisSpacing: 10,
              ),
              itemCount: sampleProducts.length,
              itemBuilder: (ctx, i) {
                final prod = sampleProducts[i];
                return ElevatedButton(
                  onPressed: () {
                    cart.addItem(
                      prod['id'] as String,
                      prod['title'] as String,
                      prod['price'] as double,
                    );
                  },
                  child: Text(prod['title'] as String),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
