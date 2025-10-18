import 'package:flutter/material.dart';
import 'product_list_screen.dart';
import 'provider_list_screen.dart' as provider_screen;

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Productos'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProductListScreen()),
              );
            },
          ),
          ListTile(
            title: const Text('Proveedores'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const provider_screen.ProviderListScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
