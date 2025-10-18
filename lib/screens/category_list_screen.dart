import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/category_provider.dart';

class CategoryListScreen extends StatelessWidget {
  const CategoryListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categoryProvider = Provider.of<CategoryProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Categorías')),
      body: FutureBuilder(
        future: categoryProvider.fetchCategories(),
        builder: (ctx, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) return Center(child: Text('Error: ${snapshot.error}'));
          final categories = categoryProvider.categories;
          if (categories.isEmpty) return const Center(child: Text('No hay categorías'));
          return ListView.builder(
            itemCount: categories.length,
            itemBuilder: (ctx, i) {
              final cat = categories[i];
              return ListTile(
                title: Text(cat['category_name']),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => categoryProvider.deleteCategory(cat['category_id'].toString()),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
