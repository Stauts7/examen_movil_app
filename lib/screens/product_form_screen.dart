import 'package:flutter/material.dart';

class ProductFormScreen extends StatefulWidget {
  const ProductFormScreen({super.key});

  @override
  ProductFormScreenState createState() => ProductFormScreenState();
}

class ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();

  // Campos del formulario
  String? productName;
  String? productCategory;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Formulario de Producto'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                initialValue: productName,
                decoration: const InputDecoration(labelText: 'Nombre del producto'),
                onSaved: (value) => productName = value,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ingrese un nombre';
                  }
                  return null;
                },
              ),
              TextFormField(
                initialValue: productCategory,
                decoration: const InputDecoration(labelText: 'Categoría'),
                onSaved: (value) => productCategory = value,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ingrese una categoría';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    debugPrint('Producto: $productName, Categoría: $productCategory');
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Producto guardado')),
                    );
                  }
                },
                child: const Text('Guardar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
