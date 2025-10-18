import 'dart:convert';
import 'package:http/http.dart' as http;
import 'constants.dart';

/// 🌐 Clase genérica para manejar peticiones HTTP al backend
class ApiService {
  final String baseUrl = AppConfig.baseUrl;
  final String user = AppConfig.username;
  final String pass = AppConfig.password;

  /// 🔐 Cabeceras con autenticación básica
  Map<String, String> _buildHeaders() {
    final basicAuth =
        'Basic ${base64Encode(utf8.encode('$user:$pass'))}';
    return {
      'Authorization': basicAuth,
      'Content-Type': 'application/json',
    };
  }

  /// 📥 GET → Listar
  Future<List<dynamic>> fetchData(String endpoint) async {
    final url = Uri.parse('$baseUrl/$endpoint');
    final response = await http.get(url, headers: _buildHeaders());

    if (response.statusCode == 200) {
      try {
        final decoded = jsonDecode(response.body);
        return decoded is List ? decoded : [];
      } catch (e) {
        throw Exception('Error al procesar datos: $e');
      }
    } else {
      throw Exception('Error al obtener datos (${response.statusCode})');
    }
  }

  /// 🔍 GET → Obtener un elemento
  Future<Map<String, dynamic>> fetchItem(String endpoint) async {
    final url = Uri.parse('$baseUrl/$endpoint');
    final response = await http.get(url, headers: _buildHeaders());

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Error al obtener el elemento (${response.statusCode})');
    }
  }

  /// ➕ POST → Crear
  Future<void> createItem(String endpoint, Map<String, dynamic> data) async {
    final url = Uri.parse('$baseUrl/$endpoint');
    final response =
        await http.post(url, headers: _buildHeaders(), body: jsonEncode(data));

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception('Error al crear elemento (${response.statusCode})');
    }
  }

  /// ✏️ PUT o POST → Actualizar
  Future<void> updateItem(String endpoint, Map<String, dynamic> data) async {
    final url = Uri.parse('$baseUrl/$endpoint');
    final response =
        await http.post(url, headers: _buildHeaders(), body: jsonEncode(data));

    if (response.statusCode != 200) {
      throw Exception('Error al actualizar elemento (${response.statusCode})');
    }
  }

  /// ❌ POST → Eliminar
  Future<void> deleteItem(String endpoint, Map<String, dynamic> data) async {
    final url = Uri.parse('$baseUrl/$endpoint');
    final response =
        await http.post(url, headers: _buildHeaders(), body: jsonEncode(data));

    if (response.statusCode != 200) {
      throw Exception('Error al eliminar elemento (${response.statusCode})');
    }
  }
}
