import 'package:flutter/material.dart';

class ProviderDetailScreen extends StatelessWidget {
  final Map<String, String> provider;
  const ProviderDetailScreen({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle del Proveedor')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nombre: ${provider['name']}',
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text('Email: ${provider['email']}',
                style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
