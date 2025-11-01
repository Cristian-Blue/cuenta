import 'package:flutter/material.dart';

class Layout extends StatelessWidget {
  final Widget child;
  const Layout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Layout')),
      body: SafeArea(
        child: Center(
          child: Column(children: [Text('Admin Layout Body'), child]),
        ),
      ),
    );
  }
}
