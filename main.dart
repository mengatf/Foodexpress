import 'package:flutter/material.dart';
import 'dados.dart';
import 'login_page.dart';

void main() {
  runApp(FoodExpressApp());
}

class FoodExpressApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FoodExpress',
      theme: ThemeData(primarySwatch: Colors.red),
      home: LoginPage(),
    );
  }
}
