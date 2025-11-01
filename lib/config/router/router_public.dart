import 'package:cuenta/config/router/router_model.dart';
import 'package:cuenta/presentation/public/screens/screens.dart';
import 'package:flutter/material.dart';

final routerPublic = <RouterModel>[
  RouterModel(
    name: HomeScreen.name,
    screen: (context, state) => const HomeScreen(),
    title: 'Home',
    patch: '/home',
    icon: Icons.home,
    description: 'Welcome to app',
  ),
  RouterModel(
    name: RegisterScreen.name,
    screen: (context, state) => const RegisterScreen(),
    title: 'Register',
    patch: '/register',
    icon: Icons.add,
    description: 'Registrar deuda',
  ),
  RouterModel(
    name: ProductsScreen.name,
    screen: (context, state) => const ProductsScreen(),
    title: 'Product',
    patch: '/product',
    icon: Icons.shopping_bag,
    description: 'Registrar producto',
  ),
  RouterModel(
    name: DetailScreen.name,
    screen: (context, state) {
      final id = state.pathParameters['id']!;
      return DetailScreen(id: id);
    },
    title: 'Detail product',
    patch: '/product/:id',
    icon: Icons.info,
    description: 'Ver producto',
    inDrawer: false,
  ),
];
