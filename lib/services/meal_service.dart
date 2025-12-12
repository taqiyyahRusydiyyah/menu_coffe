import 'dart:convert';
import 'package:http/http.dart' as http;

class MealService {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  // Get all categories
  Future<List<dynamic>> getCategories() async {
    try {
      final response = await http.get(
          Uri.parse('$baseUrl/categories.php')
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['categories'] ?? [];
      } else {
        throw Exception('Failed to load categories');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Get meals by category
  Future<List<dynamic>> getMealsByCategory(String category) async {
    try {
      final response = await http.get(
          Uri.parse('$baseUrl/filter.php?c=$category')
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['meals'] ?? [];
      } else {
        throw Exception('Failed to load meals');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Search meals by name
  Future<List<dynamic>> searchMeals(String query) async {
    try {
      final response = await http.get(
          Uri.parse('$baseUrl/search.php?s=$query')
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['meals'] ?? [];
      } else {
        throw Exception('Failed to search meals');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Get meal detail by ID
  Future<dynamic> getMealDetail(String id) async {
    try {
      final response = await http.get(
          Uri.parse('$baseUrl/lookup.php?i=$id')
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['meals'] != null ? data['meals'][0] : null;
      } else {
        throw Exception('Failed to load meal detail');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}