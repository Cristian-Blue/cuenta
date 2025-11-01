import 'package:cuenta/presentation/public/widgets/layout/drawer_widget.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  static const String name = 'home_screen';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Screen')),
      drawer: DrawerWidget(),
      body: const Center(child: Text('Welcome to the Home Screen!')),
    );
  }
}
