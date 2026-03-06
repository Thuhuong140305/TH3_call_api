import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  // base url for dummyjson categories
  static const _base = 'https://dummyjson.com/products/category';

  /// Fetches products for the given [category].
  ///
  /// Throws an exception when the request fails or the response cannot be
  /// parsed. The caller should wrap this call in try/catch to handle errors.
  static Future<List<Product>> fetchProducts(String category) async {
    final url = '$_base/$category';
    final uri = Uri.parse(url);
    
    try {
      final resp = await http.get(uri);
      if (resp.statusCode != 200) {
        throw Exception('Server returned status code ${resp.statusCode}');
      }
      final body = json.decode(resp.body) as Map<String, dynamic>;
      final productsJson = body['products'] as List<dynamic>;
      return productsJson
          .map((e) => Product.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      // rethrow so callers can display appropriate UI
      throw Exception('Failed to load products: $e');
    }
  }
}
