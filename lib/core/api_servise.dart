import 'package:dio/dio.dart';

import '../features/products/data/models/products/products.dart';

class ApiService {
  Future<List<Products>> getProducts(String price) async {
    Dio dio = Dio();

    final response = await dio.get(
      'https://api.escuelajs.co/api/v1/products/',
      queryParameters: price.isEmpty ? {} : {'price': int.tryParse(price) ?? 0},
    );

    List data = response.data;

    return data.map((e) => Products.fromJson(e)).toList();
  }
}
