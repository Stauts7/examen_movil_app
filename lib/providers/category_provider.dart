import 'package:flutter/material.dart';
import '../core/api_service.dart';

class CategoryProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Map<String, dynamic>> _categories = [];
  bool _loading = false;
  String? _error;

  List<Map<String, dynamic>> get categories => _categories;
  bool get loading => _loading;
  String? get error => _error;

  /// Obtener todas las categorías
  Future<void> fetchCategories() async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final data = await _apiService.fetchData('ejemplos/category_list_rest/');
      _categories =
          data.map<Map<String, dynamic>>((e) => Map<String, dynamic>.from(e)).toList();
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  /// Crear categoría
  Future<void> createCategory(Map<String, dynamic> category) async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      await _apiService.createItem('ejemplos/category_add_rest/', category);
      await fetchCategories();
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  /// Actualizar categoría
  Future<void> updateCategory(Map<String, dynamic> category) async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      await _apiService.createItem('ejemplos/category_edit_rest/', category);
      await fetchCategories();
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  /// Eliminar categoría
  Future<void> deleteCategory(String id) async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      await _apiService.createItem(
          'ejemplos/category_del_rest/', {'category_id': int.parse(id)});
      _categories.removeWhere((cat) => cat['category_id'].toString() == id);
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
