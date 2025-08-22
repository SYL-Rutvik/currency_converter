import 'package:flutter/material.dart';

class CurrencyApp extends StatefulWidget {
  @override
  _CurrencyAppState createState() => _CurrencyAppState();
}

class _CurrencyAppState extends State<CurrencyApp> {
  final TextEditingController _amountController = TextEditingController();
  String _fromCurrency = 'INR';
  String _toCurrency = 'INR';
  double _result = 0.0;

  final List<String> _currencies = ['INR', 'PAISA', 'USD', 'EURO', 'YEN'];
  final Map<String, double> _exchangeRates = {
    'INR_USD': 0.012,
    'USD_INR': 83.0,
    'INR_EURO': 0.011,
    'EURO_INR': 91.0,
    'INR_YEN': 1.88,
    'YEN_INR': 0.53,
    'USD_EURO': 0.92,
    'EURO_USD': 1.09,
    'USD_YEN': 156.0,
    'YEN_USD': 0.0064,
    'EURO_YEN': 167.0,
    'YEN_EURO': 0.006,
    'INR_PAISA': 100.0,
    'PAISA_INR': 0.01,

    // PAISA ↔ USD
    'PAISA_USD': 0.012 / 100, // since 1 paisa = 0.01 INR
    'USD_PAISA': 83.0 * 100,

    // PAISA ↔ EURO
    'PAISA_EURO': 0.011 / 100,
    'EURO_PAISA': 91.0 * 100,

    'PAISA_YEN': 1.88 / 100,
    'YEN_PAISA': 0.53 * 100,
    // Add more rates as needed
  };

  void _convert() {
    double amount = double.tryParse(_amountController.text) ?? 0.0;
    String key = '${_fromCurrency}_${_toCurrency}';
    double rate = _exchangeRates[key] ?? 1.0;
    if (_fromCurrency == _toCurrency) {
      rate = 1.0; // No conversion needed if both currencies are the same
    }
    setState(() {
      _result = amount * rate;
    });
  }

  Widget _buildCurrencyRadioBox(
    String title,
    String groupValue,
    ValueChanged<String?> onChanged,
  ) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blueGrey[50],
        border: Border.all(color: Colors.blueGrey.shade100),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          ..._currencies.map(
            (currency) => RadioListTile<String>(
              title: Text(currency),
              value: currency,
              groupValue: groupValue,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Currency Converter')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Enter amount',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              _buildCurrencyRadioBox('From Country', _fromCurrency, (val) {
                setState(() {
                  _fromCurrency = val!;
                });
              }),
              _buildCurrencyRadioBox('To Country', _toCurrency, (val) {
                setState(() {
                  _toCurrency = val!;
                });
              }),
              SizedBox(height: 16),
              ElevatedButton(onPressed: _convert, child: Text('Convert')),
              SizedBox(height: 16),
              Text(
                'Converted Amount: ${_result.toStringAsFixed(2)} $_toCurrency',
                style: TextStyle(fontSize: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
