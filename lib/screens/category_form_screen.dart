import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/category_provider.dart';

class CategoryFormScreen extends StatefulWidget {
  final int? categoryId;
  const CategoryFormScreen({super.key, this.categoryId});

  @override
  State<CategoryFormScreen> createState() => _CategoryFormScreenState();
}

class _CategoryFormScreenState extends State<CategoryFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    final categoryProvider = Provider.of<CategoryProvider>(context, listen: false);

    if (widget.categoryId != null) {
      _isEditing = true;
      final category = categoryProvider.categories.firstWhere(
        (c) => c['category_id'] == widget.categoryId,
        orElse: () => {},
      );

      if (category.isNotEmpty) {
        _nameController.text = category['category_name'] ?? '';
      }
    }
  }

  void _saveForm() async {
    if (!_formKey.currentState!.validate()) return;

    final newCategory = {
      'category_name': _nameController.text,
    };

    final provider = Provider.of<CategoryProvider>(context, listen: false);

    if (_isEditing && widget.categoryId != null) {
      // ✅ Corrección: convertir el id a String si el método lo necesita
      newCategory['category_id'] = widget.categoryId.toString();
      await provider.updateCategory(newCategory);
    } else {
      await provider.createCategory(newCategory);
    }

    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar categoría' : 'Nueva categoría'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration:
                    const InputDecoration(labelText: 'Nombre de la categoría'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Campo requerido' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveForm,
                child: Text(_isEditing ? 'Actualizar' : 'Guardar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
