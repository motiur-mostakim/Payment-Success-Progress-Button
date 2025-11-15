import 'package:flutter/material.dart';
import 'package:payment_button/with_package_payment_success_button.dart';
import 'package:payment_button/without_package_payment_success_button.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Center(
          child: MyHoldButton(),
        ),
      ),
    );
  }
}


