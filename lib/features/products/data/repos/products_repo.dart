import 'package:newproject/core/api_servise.dart';
import 'package:newproject/features/products/data/models/products/products.dart';

class ProductsRepository {
  final ApiService apiService;

  ProductsRepository({required this.apiService});

  Future<List<Products>> fetchProducts({String price = ''}) async {
    return await apiService.getProducts(price);
  }
}
