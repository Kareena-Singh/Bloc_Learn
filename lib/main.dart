import 'package:counter_app/api_app/bloc/product_bloc.dart';
import 'package:counter_app/api_app/bloc/product_screen.dart';
import 'package:counter_app/api_app/cubit/product_cubit.dart';

// import 'package:counter_app/api_app/cubit/product_screen.dart';
import 'package:counter_app/counter_app/bloc/counter_screen.dart';
import 'package:counter_app/login_app/bloc/login_bloc.dart';
import 'package:counter_app/login_app/bloc/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'counter_app/bloc/counter_bloc.dart';
import 'counter_app/cubit/counter_cubit.dart';

// import 'counter_app/cubit/counter_screen.dart';
import 'login_app/cubit/login_cubit.dart';
// import 'login_app/cubit/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        //Cubit
        BlocProvider(create: (_) => CounterCubit()),
        BlocProvider(create: (_) => LoginCubit()),
        BlocProvider(create: (_) => ProductCubit()),

        //Bloc
        BlocProvider(create: (_) => CounterBloc()),
        BlocProvider(create: (_) => LoginBloc()),
        BlocProvider(create: (_) => ProductBloc()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        // Cubit
        // home: const CounterScreen(),
        // home: const LoginScreen(),
        // home: const ProductScreen(),

        //Bloc
        // home: const CounterScreen(),
        // home: const LoginScreen(),
        home: const ProductScreen(),
      ),
    );
  }
}
