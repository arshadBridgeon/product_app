import 'dart:developer';
import 'package:dio/dio.dart';
import '../model/product_model.dart';

class ProductService {
  final Dio dio = Dio();
  final String baseUrl = "https://barakahbazar.alisonsnewdemo.online/api";

  // Mock data if API fails
  List<Product> mockProducts = [
    Product(
      slug: "1",
      name: "Product A",
      store: "Store X",
      manufacturer: "Brand Y",
      symbolLeft: "\$",
      symbolRight: "",
      oldPrice: "100",
      price: "80",
      discount: "20%",
      image: "https://via.placeholder.com/150",
    ),
    Product(
      slug: "2",
      name: "Product B",
      store: "Store Z",
      manufacturer: "Brand W",
      symbolLeft: "\$",
      symbolRight: "",
      oldPrice: "200",
      price: "150",
      discount: "25%",
      image: "https://via.placeholder.com/150",
    ),
  ];

  Future<List<Product>> fetchProducts({
    required String id,
    required String token,
  }) async {
    try {
      final response = await dio.post(
        '$baseUrl/products/en',
        data: {'id': id, 'token': token, 'by': 'category'},
      );

      log('Products Response: ${response.data}');

      if (response.statusCode == 200) {
        final data = response.data;
        final newArrivals = data['data']['newarrivals'] as List<dynamic>;
        return newArrivals.map((e) => Product.fromJson(e)).toList();
      } else {
        return mockProducts;
      }
    } catch (e) {
      log('Error fetching products: $e');
      return mockProducts; // fallback
    }
  }
}
