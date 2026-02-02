import 'package:flutter/material.dart';
import 'package:food_order_140/apage.dart';
import 'package:food_order_140/bpage.dart';
import 'package:food_order_140/cpage.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const Apage(),
        '/p1': (context) => const Bpage(),
        '/p2': (context) => const Cpage(),
      },
    );
  }
}
