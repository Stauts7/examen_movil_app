import 'package:flutter/material.dart';
import '../core/api_service.dart';

class ProviderProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Map<String, dynamic>> _providerList = [];
  bool _loading = false;
  String? _error;

  List<Map<String, dynamic>> get providerList => _providerList;
  bool get loading => _loading;
  String? get error => _error;

  /// Obtener proveedores
  Future<void> fetchProviders() async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final data = await _apiService.fetchData('ejemplos/provider_list_rest/');
      _providerList =
          data.map<Map<String, dynamic>>((e) => Map<String, dynamic>.from(e)).toList();
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  /// Crear proveedor
  Future<void> createProvider(Map<String, dynamic> provider) async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      await _apiService.createItem('ejemplos/provider_add_rest/', provider);
      await fetchProviders();
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  /// Actualizar proveedor
  Future<void> updateProvider(Map<String, dynamic> provider) async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      await _apiService.createItem('ejemplos/provider_edit_rest/', provider);
      await fetchProviders();
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  /// Eliminar proveedor
  Future<void> deleteProvider(String id) async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      await _apiService.createItem(
          'ejemplos/provider_del_rest/', {'provider_id': int.parse(id)});
      _providerList.removeWhere((prov) => prov['provider_id'].toString() == id);
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
