import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora SENAI',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const MyHomePage(title: 'Calculadora SENAI'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  double _firstNumber = 0.0;
  String _operator = '';
  String _display = '0';
  bool _isNewNumber = true;

  void _onNumberPress(String number) {
    setState(() {
      if (_isNewNumber) {
        _display = number;
        _isNewNumber = false;
      } else {
        _display += number;
      }
    });
  }

  void _onOperatorPress(String op) {
    setState(() {
      _firstNumber = double.tryParse(_display) ?? 0.0;
      _operator = op;
      _isNewNumber = true;
    });
  }

  void _onEqualsPress() {
    setState(() {
      double secondNumber = double.tryParse(_display) ?? 0.0;
      double result = 0.0;
      switch (_operator) {
        case '+':
          result = _firstNumber + secondNumber;
          break;
        case '-':
          result = _firstNumber - secondNumber;
          break;
        case '*':
          result = _firstNumber * secondNumber;
          break;
        case '/':
          if (secondNumber != 0) {
            result = _firstNumber / secondNumber;
          } else {
            result = double.nan; // Division by zero
          }
          break;
      }
      _display = result.toString();
      _isNewNumber = true;
      _operator = '';
    });
  }

  void _onClearPress() {
    setState(() {
      _display = '0';
      _firstNumber = 0.0;
      _operator = '';
      _isNewNumber = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(widget.title),
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.all(20),
              child: Text(
                _display,
                style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Column(
            children: [
              Row(
                children: [
                  _buildButton('7'),
                  _buildButton('8'),
                  _buildButton('9'),
                  _buildOperatorButton('/'),
                ],
              ),
              Row(
                children: [
                  _buildButton('4'),
                  _buildButton('5'),
                  _buildButton('6'),
                  _buildOperatorButton('*'),
                ],
              ),
              Row(
                children: [
                  _buildButton('1'),
                  _buildButton('2'),
                  _buildButton('3'),
                  _buildOperatorButton('-'),
                ],
              ),
              Row(
                children: [
                  _buildButton('0'),
                  _buildButton('C', onPressed: _onClearPress),
                  _buildButton('=', onPressed: _onEqualsPress),
                  _buildOperatorButton('+'),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildButton(String text, {VoidCallback? onPressed}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ElevatedButton(
          onPressed: onPressed ?? () => _onNumberPress(text),
          child: Text(text, style: const TextStyle(fontSize: 24)),
        ),
      ),
    );
  }

  Widget _buildOperatorButton(String text) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ElevatedButton(
          onPressed: () => _onOperatorPress(text),
          style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
          child: Text(text, style: const TextStyle(fontSize: 24)),
        ),
      ),
    );
  }
}
