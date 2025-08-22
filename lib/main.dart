import 'package:flutter/material.dart';
import 'package:currency_converter/screen/currency_app.dart'; // Import your currency converter screen

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Currency Converter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: CurrencyApp(), // Show your currency converter here
    );
  }
}
/*
1.create  a flutter app to convert distance from unit to another unit use dropdown button 
to select the unit .there should be two dropdown buttons one for the from unit
and one for the to unit.use textfield to enter the distance.

2. create rregistration form using flutter with the following fields
1.name
2.email
3.password
4.confirm password
5.phone number
6.address
7.4 subject marks
validate the form using form widget and textformfield widget 
use regex to validate email and phone number .
pass value from one flutter widget to another widget using getex
calculate total and average of 4 subject marks and display it in the second widget.


*/