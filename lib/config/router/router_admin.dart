import 'package:cuenta/config/router/router_model.dart';
import 'package:cuenta/presentation/admin/screens/screen.dart';
import 'package:flutter/material.dart';

final routerConfigAdmin = <RouterModel>[
  RouterModel(
    name: UserScreen.name,
    screen: (context, state) => const UserScreen(),
    title: 'Admin Dashboard',
    patch: '/admin/user',
    icon: Icons.person_outline,
    description: 'Admin users management',
  ),
  RouterModel(
    name: HistoryScreen.name,
    screen: (context, state) => const HistoryScreen(),
    title: 'User Management',
    patch: '/admin/hisotry',
    icon: Icons.history,
    description: 'Manage application hisotry',
  ),
];
