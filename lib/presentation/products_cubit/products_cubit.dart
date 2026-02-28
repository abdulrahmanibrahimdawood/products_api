import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newproject/features/products/data/repos/products_repo.dart';

import 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final ProductsRepository repository;

  ProductsCubit({required this.repository}) : super(ProductsInitial());

  Future<void> getProducts(String price) async {
    try {
      emit(ProductsLoading());

      final products = await repository.fetchProducts(price: price);

      emit(ProductsSuccess(products));
    } catch (e) {
      emit(ProductsError(e.toString()));
    }
  }
}
