import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final double result;
  final String currency;

  const ResultScreen({Key? key, required this.result, required this.currency})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Conversion Result')),
      body: Center(
        child: Text(
          'Result: $result $currency',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
