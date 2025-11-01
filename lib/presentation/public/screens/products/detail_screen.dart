import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  static const String name = "deatil_Screen";
  final String id;

  const DetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Text(id));
  }
}
