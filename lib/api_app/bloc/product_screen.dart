import 'package:counter_app/api_app/bloc/product_bloc.dart';
import 'package:counter_app/api_app/bloc/product_event.dart';
import 'package:counter_app/api_app/bloc/product_state.dart';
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
    context.read<ProductBloc>().add(LoadProducts());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Product Screen')),
      body: BlocConsumer<ProductBloc, ProductState>(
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
                context.read<ProductBloc>().add(LoadProducts());
              },
              child: const Text('Retry'),
            ),
          );
        },
      ),
    );
  }
}
