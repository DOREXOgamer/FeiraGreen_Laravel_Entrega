import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://localhost:8000/api';

  // Products
  static Future<List<dynamic>> getProducts() async {
    final response = await http.get(Uri.parse('$baseUrl/produtos'));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    }
    throw Exception('Failed to load products');
  }

  static Future<dynamic> getProduct(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/produtos/$id'));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    }
    throw Exception('Failed to load product');
  }

  // Auth
  static Future<dynamic> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      body: {'email': email, 'password': password},
    );
    return json.decode(response.body);
  }

  static Future<dynamic> register(Map<String, dynamic> userData) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register'),
      body: userData,
    );
    return json.decode(response.body);
  }

  // Cart
  static Future<dynamic> addToCart(Map<String, dynamic> cartItem) async {
    final response = await http.post(
      Uri.parse('$baseUrl/cart/add'),
      body: cartItem,
    );
    return json.decode(response.body);
  }

  static Future<List<dynamic>> getCartItems(int userId) async {
    final response = await http.get(Uri.parse('$baseUrl/cart/$userId'));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    }
    throw Exception('Failed to load cart');
  }
}
