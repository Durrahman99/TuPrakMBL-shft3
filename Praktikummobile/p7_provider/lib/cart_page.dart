import 'package:flutter/material.dart';
import 'package:p7_provider/cart_model.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Keranjang Anda'),
      ),
      body: Consumer<CartModel>(
        builder: (context, cart, child) {
          if (cart.items.isEmpty) {
           return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.shopping_cart_outlined,
                  size: 90,
                  color: Colors.grey.shade400,
              ),
              const SizedBox(height: 12),
              Text(
                'Keranjang masih kosong',
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
              ),
              ],
            ),
          );
        }          

          return ListView.builder(
            itemCount: cart.items.length,
            itemBuilder: (context, index) {
              final item = cart.items[index];

              return ListTile(
                contentPadding: const EdgeInsets.all(10),
                leading: ClipRRect(
                  child: Image.network(
                    item.gambar,
                    fit: BoxFit.cover,
                    width: 50,
                    height: 50,
                  ),
                ),
                title: Text(item.nama),
                trailing: TextButton.icon(
                  onPressed: () {
                    cart.remove(item);
                  },
                  icon: const Icon(Icons.delete, color: Colors.red),
                  label: const Text(
                    'Hapus',
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}