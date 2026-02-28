import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newproject/features/products/data/models/products/products.dart';
import 'package:newproject/presentation/products_cubit/products_cubit.dart';
import 'package:newproject/presentation/products_cubit/products_state.dart';

class ListViewBlocBuilder extends StatelessWidget {
  const ListViewBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductsCubit, ProductsState>(
      builder: (context, state) {
        if (state is ProductsLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is ProductsError) {
          return Center(child: Text(state.message));
        }

        if (state is ProductsSuccess) {
          final List<Products> products = state.products;

          if (products.isEmpty) {
            return const Center(child: Text("No products found"));
          }

          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];

              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  leading: Image.network(
                    product.images?.isNotEmpty == true
                        ? product.images!.first
                        : 'https://via.placeholder.com/150',
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                  title: Text(product.title ?? ''),
                  subtitle: Text(product.category?.name ?? ''),
                  trailing: Text("\$${product.price}"),
                ),
              );
            },
          );
        }

        return const SizedBox();
      },
    );
  }
}
