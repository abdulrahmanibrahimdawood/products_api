import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newproject/presentation/screens/widgets/list_view_bloc_builder.dart';
import 'package:newproject/presentation/screens/widgets/price_search_feild.dart';

import '../products_cubit/products_cubit.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final TextEditingController _controller = TextEditingController();
  Timer? _debounce;

  @override
  void dispose() {
    _controller.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      context.read<ProductsCubit>().getProducts(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Products"), centerTitle: true),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: PriceSearchField(
              controller: _controller,
              onChanged: _onSearchChanged,
              onClear: () {
                _controller.clear();
                context.read<ProductsCubit>().getProducts('');
              },
            ),
          ),
          const SizedBox(height: 12),
          Expanded(child: ListViewBlocBuilder()),
        ],
      ),
    );
  }
}
