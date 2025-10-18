import 'package:flutter/material.dart';
import '../core/api_service.dart';

class ProductProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Map<String, dynamic>> _products = [];
  bool _loading = false;
  String? _error;

  List<Map<String, dynamic>> get products => _products;
  bool get loading => _loading;
  String? get error => _error;

  Future<void> fetchProducts() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final data = await _apiService.fetchData('ejemplos/product_list_rest/');
      _products = data.map<Map<String, dynamic>>((e) => Map<String, dynamic>.from(e)).toList();
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> createProduct(Map<String, dynamic> product) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      await _apiService.createItem('ejemplos/product_add_rest/', product);
      await fetchProducts();
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> updateProduct(Map<String, dynamic> product) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      await _apiService.createItem('ejemplos/product_edit_rest/', product);
      await fetchProducts();
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> deleteProduct(String id) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      await _apiService.createItem('ejemplos/product_del_rest/', {'product_id': int.parse(id)});
      _products.removeWhere((prod) => prod['product_id'].toString() == id);
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
