import 'package:flutter/material.dart';
import '../services/meal_service.dart';

class MealProvider extends ChangeNotifier {
  final MealService _mealService = MealService();

  List<dynamic> _meals = [];
  List<dynamic> _categories = [];
  bool _isLoading = false;
  String _errorMessage = '';

  List<dynamic> get meals => _meals;
  List<dynamic> get categories => _categories;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  // Fetch categories
  Future<void> fetchCategories() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      _categories = await _mealService.getCategories();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Fetch meals by category
  Future<void> fetchMealsByCategory(String category) async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      _meals = await _mealService.getMealsByCategory(category);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Search meals
  Future<void> searchMeals(String query) async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      _meals = await _mealService.searchMeals(query);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Get meal detail
  Future<dynamic> getMealDetail(String id) async {
    try {
      return await _mealService.getMealDetail(id);
    } catch (e) {
      throw Exception('Failed to load meal detail: $e');
    }
  }
}