import 'package:flutter/material.dart';
import '../service/product_service.dart';
import '../model/product_model.dart';

class ProductProvider extends ChangeNotifier {
  final ProductService _service = ProductService();
  List<Product> _products = [];
  bool _isLoading = true;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;

  Future<void> fetchProducts({required String id, required String token}) async {
    _isLoading = true;
    notifyListeners();

    _products = await _service.fetchProducts(id: id, token: token);

    _isLoading = false;
    notifyListeners();
  }
}
