import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newproject/core/bloc_observer.dart';
import 'package:newproject/features/products/data/repos/products_repo.dart';
import 'package:newproject/presentation/products_cubit/products_cubit.dart';
import 'package:newproject/presentation/screens/products_screen.dart';

import 'core/api_servise.dart';

void main() {
  Bloc.observer = AppObserver();
  final apiService = ApiService();
  final repository = ProductsRepository(apiService: apiService);

  runApp(
    BlocProvider(
      create: (_) => ProductsCubit(repository: repository)..getProducts(''),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProductsScreen(),
    );
  }
}
