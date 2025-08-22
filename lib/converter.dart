// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// class ConvertCurrency extends StatelessWidget {
//   const ConvertCurrency({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Currency Converter')),

//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             const Text(
//               'Welcome to the Currency Converter!',
//               style: TextStyle(fontSize: 24),
//             ),
//             const SizedBox(height: 20),
//             TextField(
//               decoration: const InputDecoration(
//                 border: OutlineInputBorder(),
//                 labelText: 'Enter amount',
//               ),
//               keyboardType: TextInputType.number,
//             ),
//             const SizedBox(height: 20),

//             radioGroup<String>(
//               value: 'USD',
//               items: const [
//                 DropdownMenuItem(value: 'USD', child: Text('USD')),
//                 DropdownMenuItem(value: 'EUR', child: Text('EUR')),
//                 DropdownMenuItem(value: 'GBP', child: Text('GBP')),
//               ],
//               onChanged: (value) {
//                 // Handle currency selection
//               },
//             ),
//             const SizedBox(height: 20),
//             TextField(
//               decoration: const InputDecoration(
//                 border: OutlineInputBorder(),
//                 labelText: 'To Currency (e.g., EUR)',
//               ),
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: (
                
//               ) {
                
//               },
//               child: const Text('Convert'),

//             ),
//           ],
//         ),
//       ),
//     );
//   }
  
//   radioGroup({required String value, required List<DropdownMenuItem<String>> items, required Null Function(dynamic value) onChanged}) {}
// }
