import 'package:counter_app/api_app/cubit/product_cubit.dart';
import 'package:counter_app/api_app/cubit/product_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {

  @override
  void initState() {
    super.initState();
    context.read<ProductCubit>().fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Counter Screen')),
      body: BlocConsumer<ProductCubit, ProductState>(
        listener: (context, state) {
          if (state.error != null) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.error!)));
          }
        },
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.data.isNotEmpty) {
            return ListView.builder(
              itemCount: state.data.length,
              itemBuilder: (context, index) {
                return ListTile(title: Text(state.data[index]));
              },
            );
          }

          return Center(
            child: ElevatedButton(
              onPressed: () {
                context.read<ProductCubit>().fetchProducts();
              },
              child: const Text('Retry'),
            ),
          );
        },
      ),
    );
  }
}
