import 'package:flutter/material.dart';

class CurrencyConverterScreen extends StatefulWidget {
  @override
  _CurrencyConverterScreenState createState() =>
      _CurrencyConverterScreenState();
}

class _CurrencyConverterScreenState extends State<CurrencyConverterScreen> {
  Map<String, dynamic>? _exchangeRates;
  String _baseCurrency = 'PKR';
  String _targetCurrency = 'USD';
  double _enteredAmount = 100.0;
  final TextEditingController _amountController = TextEditingController();

  // Color scheme constants
  static const primaryBackgroundColor = Color(0xFF0A0E21);
  static const cardBackgroundColor = Color(0xFF1D1E33);
  static const primaryButtonColor = Color(0xFFEB1555);
  static const accentColor = Color(0xFF00B4DB);
  static const textColor = Colors.white;

  final Map<String, double> _usdBasedRates = {
    'PKR': 277.5,
    'AED': 3.67,
    'INR': 83.2,
    'CNY': 7.1,
    'USD': 1.0,
  };

  @override
  void initState() {
    super.initState();
    _amountController.text = _enteredAmount.toStringAsFixed(2);
    _fetchExchangeRates();
  }

  void _fetchExchangeRates() {
    try {
      final base = _baseCurrency;
      final baseRate = _usdBasedRates[base] ?? 1.0;

      final conversionRates = Map<String, double>.fromEntries(
        _usdBasedRates.entries.map((entry) {
          final rate = entry.value / baseRate;
          return MapEntry(entry.key, rate);
        }),
      );

      setState(() {
        _exchangeRates = {'conversion_rates': conversionRates};
      });
    } catch (e) {
      print('Error fetching exchange rates: $e');
    }
  }

  void _convertCurrency() {
    final newAmount = double.tryParse(_amountController.text) ?? _enteredAmount;
    setState(() {
      _enteredAmount = newAmount;
    });
  }

  void _swapCurrencies() {
    setState(() {
      final temp = _baseCurrency;
      _baseCurrency = _targetCurrency;
      _targetCurrency = temp;
    });
    _fetchExchangeRates();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryBackgroundColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 40),
              Text(
                'CurrenSee',
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                  letterSpacing: 1.5,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Currency Converter',
                style: TextStyle(
                  fontSize: 16,
                  color: textColor.withOpacity(0.7),
                ),
              ),
              SizedBox(height: 32),
              CurrencySelectorRow(
                baseCurrency: _baseCurrency,
                targetCurrency: _targetCurrency,
                onBaseCurrencyChanged: (newCurrency) {
                  setState(() {
                    _baseCurrency = newCurrency;
                  });
                  _fetchExchangeRates();
                },
                onTargetCurrencyChanged: (newCurrency) {
                  setState(() {
                    _targetCurrency = newCurrency;
                  });
                },
                onSwapPressed: _swapCurrencies,
              ),
              SizedBox(height: 24),
              if (_exchangeRates != null)
                ExchangeRateBox(
                  baseCurrency: _baseCurrency,
                  targetCurrency: _targetCurrency,
                  exchangeRates: _exchangeRates!,
                  enteredAmount: _enteredAmount,
                  amountController: _amountController,
                  onConvertPressed: _convertCurrency,
                ),
              SizedBox(height: 28),
              Text(
                'CURRENT RATES',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                  letterSpacing: 1.2,
                ),
              ),
              SizedBox(height: 16),
              if (_exchangeRates != null)
                CurrentRatesList(
                  exchangeRates: _exchangeRates!,
                  baseCurrency: _baseCurrency,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class CurrencySelectorRow extends StatelessWidget {
  final String baseCurrency;
  final String targetCurrency;
  final Function(String) onBaseCurrencyChanged;
  final Function(String) onTargetCurrencyChanged;
  final VoidCallback onSwapPressed;

  const CurrencySelectorRow({
    required this.baseCurrency,
    required this.targetCurrency,
    required this.onBaseCurrencyChanged,
    required this.onTargetCurrencyChanged,
    required this.onSwapPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _CurrencyConverterScreenState.cardBackgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: CurrencyDropdown(
              selectedCurrency: baseCurrency,
              onCurrencyChanged: onBaseCurrencyChanged,
              label: 'From',
            ),
          ),
          SizedBox(width: 16),
          IconButton(
            onPressed: onSwapPressed,
            icon: Icon(Icons.swap_horiz, color: Colors.white),
            style: IconButton.styleFrom(
              backgroundColor: _CurrencyConverterScreenState.accentColor,
              padding: EdgeInsets.all(12),
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: CurrencyDropdown(
              selectedCurrency: targetCurrency,
              onCurrencyChanged: onTargetCurrencyChanged,
              label: 'To',
            ),
          ),
        ],
      ),
    );
  }
}

class CurrencyDropdown extends StatelessWidget {
  final String selectedCurrency;
  final Function(String) onCurrencyChanged;
  final String label;

  const CurrencyDropdown({
    required this.selectedCurrency,
    required this.onCurrencyChanged,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: _CurrencyConverterScreenState.textColor.withOpacity(0.7),
            fontSize: 14,
          ),
        ),
        SizedBox(height: 8),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: _CurrencyConverterScreenState.primaryBackgroundColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _CurrencyConverterScreenState.textColor.withOpacity(0.2),
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selectedCurrency,
              icon: Icon(Icons.arrow_drop_down, color: Colors.white),
              dropdownColor: _CurrencyConverterScreenState.cardBackgroundColor,
              style: TextStyle(
                color: _CurrencyConverterScreenState.textColor,
                fontSize: 16,
              ),
              items: ['PKR', 'USD', 'AED', 'INR', 'CNY'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  onCurrencyChanged(newValue);
                }
              },
            ),
          ),
        ),
      ],
    );
  }
}

class ExchangeRateBox extends StatefulWidget {
  final String baseCurrency;
  final String targetCurrency;
  final Map<String, dynamic> exchangeRates;
  final double enteredAmount;
  final TextEditingController amountController;
  final VoidCallback onConvertPressed;

  const ExchangeRateBox({
    required this.baseCurrency,
    required this.targetCurrency,
    required this.exchangeRates,
    required this.enteredAmount,
    required this.amountController,
    required this.onConvertPressed,
  });

  @override
  _ExchangeRateBoxState createState() => _ExchangeRateBoxState();
}

class _ExchangeRateBoxState extends State<ExchangeRateBox> {
  @override
  void didUpdateWidget(ExchangeRateBox oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.enteredAmount != widget.enteredAmount) {
      widget.amountController.text = widget.enteredAmount.toStringAsFixed(2);
    }
  }

  @override
  Widget build(BuildContext context) {
    final double rate = widget.exchangeRates['conversion_rates'][widget.targetCurrency] ?? 1.0;
    final double convertedAmount = widget.enteredAmount * rate;

    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _CurrencyConverterScreenState.cardBackgroundColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.baseCurrency,
                style: TextStyle(
                  color: _CurrencyConverterScreenState.accentColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Icon(
                Icons.currency_exchange,
                color: _CurrencyConverterScreenState.accentColor,
                size: 30,
              ),
              Text(
                widget.targetCurrency,
                style: TextStyle(
                  color: _CurrencyConverterScreenState.accentColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          TextField(
            controller: widget.amountController,
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            style: TextStyle(
              color: _CurrencyConverterScreenState.textColor,
              fontSize: 18,
            ),
            decoration: InputDecoration(
              labelText: "Enter Amount",
              labelStyle: TextStyle(
                color: _CurrencyConverterScreenState.textColor.withOpacity(0.7),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: _CurrencyConverterScreenState.textColor.withOpacity(0.3),
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: _CurrencyConverterScreenState.textColor.withOpacity(0.3),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: _CurrencyConverterScreenState.accentColor,
                ),
              ),
              filled: true,
              fillColor: _CurrencyConverterScreenState.primaryBackgroundColor,
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
          ),
          SizedBox(height: 16),
          ElevatedButton(
            onPressed: widget.onConvertPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: _CurrencyConverterScreenState.primaryButtonColor,
              padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 5,
              shadowColor: _CurrencyConverterScreenState.primaryButtonColor.withOpacity(0.4),
            ),
            child: Text(
              'CONVERT',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 16),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _CurrencyConverterScreenState.primaryBackgroundColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${convertedAmount.toStringAsFixed(2)} ',
                  style: TextStyle(
                    color: _CurrencyConverterScreenState.textColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                Text(
                  widget.targetCurrency,
                  style: TextStyle(
                    color: _CurrencyConverterScreenState.accentColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 8),
          Text(
            '1 ${widget.baseCurrency} = ${rate.toStringAsFixed(4)} ${widget.targetCurrency}',
            style: TextStyle(
              color: _CurrencyConverterScreenState.textColor.withOpacity(0.7),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

class CurrentRatesList extends StatelessWidget {
  final Map<String, dynamic> exchangeRates;
  final String baseCurrency;

  const CurrentRatesList({
    required this.exchangeRates,
    required this.baseCurrency,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> rates = [
      {'flag': '🇵🇰', 'currency': 'PKR', 'name': 'Pakistani Rupee'},
      {'flag': '🇺🇸', 'currency': 'USD', 'name': 'US Dollar'},
      {'flag': '🇦🇪', 'currency': 'AED', 'name': 'UAE Dirham'},
      {'flag': '🇮🇳', 'currency': 'INR', 'name': 'Indian Rupee'},
      {'flag': '🇨🇳', 'currency': 'CNY', 'name': 'Chinese Yuan'},
    ];

    return Container(
      decoration: BoxDecoration(
        color: _CurrencyConverterScreenState.cardBackgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: rates.map((rate) {
          final double rateValue = exchangeRates['conversion_rates'][rate['currency']] ?? 1.0;
          return ListTile(
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: _CurrencyConverterScreenState.primaryBackgroundColor,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  rate['flag']!,
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ),
            title: Text(
              rate['currency']!,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: _CurrencyConverterScreenState.textColor,
              ),
            ),
            subtitle: Text(
              rate['name']!,
              style: TextStyle(
                fontSize: 12,
                color: _CurrencyConverterScreenState.textColor.withOpacity(0.6),
              ),
            ),
            trailing: Text(
              rateValue.toStringAsFixed(4),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: _CurrencyConverterScreenState.accentColor,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}