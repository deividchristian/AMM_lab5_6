import 'package:flutter/material.dart';
import 'dart:math' as math;

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _output = "0";
  String _currentNumber = "0";
  double _num1 = 0;
  double _num2 = 0;
  String _operand = "";

  void _buttonPressed(String buttonText) {
    setState(() {
      if (buttonText == "C") {
        _output = "0";
        _currentNumber = "0";
        _num1 = 0;
        _num2 = 0;
        _operand = "";
      } else if (buttonText == "π") {
        _currentNumber = math.pi.toStringAsFixed(8);
        if (_currentNumber.contains('.')) {
          _currentNumber = _currentNumber.replaceAll(RegExp(r"([.]*0+)(?!.*\d)"), "");
          if (_currentNumber.endsWith(".")) _currentNumber = _currentNumber.substring(0, _currentNumber.length - 1);
        }
        _output = _currentNumber;
      } else if (buttonText == "e") {
        _currentNumber = math.e.toStringAsFixed(8);
        if (_currentNumber.contains('.')) {
          _currentNumber = _currentNumber.replaceAll(RegExp(r"([.]*0+)(?!.*\d)"), "");
          if (_currentNumber.endsWith(".")) _currentNumber = _currentNumber.substring(0, _currentNumber.length - 1);
        }
        _output = _currentNumber;
      } else if (buttonText == "sin" || buttonText == "cos" || buttonText == "tan" || buttonText == "sqrt" || buttonText == "ln") {
        double val = double.parse(_output);
        double res = 0;
        if (buttonText == "sin") res = math.sin(val * (math.pi / 180));
        if (buttonText == "cos") res = math.cos(val * (math.pi / 180));
        if (buttonText == "tan") res = math.tan(val * (math.pi / 180));
        if (buttonText == "sqrt") res = math.sqrt(val);
        if (buttonText == "ln") res = math.log(val);

        _currentNumber = res.toStringAsFixed(8);
        if (_currentNumber.contains('.')) {
          _currentNumber = _currentNumber.replaceAll(RegExp(r"([.]*0+)(?!.*\d)"), "");
          if (_currentNumber.endsWith(".")) _currentNumber = _currentNumber.substring(0, _currentNumber.length - 1);
        }
        _output = _currentNumber;
      } else if (buttonText == "+" || buttonText == "-" || buttonText == "×" || buttonText == "/" || buttonText == "^") {
        _num1 = double.parse(_output);
        _operand = buttonText;
        _currentNumber = "0";
      } else if (buttonText == "=") {
        _num2 = double.parse(_output);
        if (_operand == "+") _currentNumber = (_num1 + _num2).toString();
        if (_operand == "-") _currentNumber = (_num1 - _num2).toString();
        if (_operand == "×") _currentNumber = (_num1 * _num2).toString();
        if (_operand == "/") _currentNumber = (_num1 / _num2).toString();
        if (_operand == "^") _currentNumber = math.pow(_num1, _num2).toString();

        if (_currentNumber.contains('.')) {
          _currentNumber = _currentNumber.replaceAll(RegExp(r"([.]*0+)(?!.*\d)"), "");
          if (_currentNumber.endsWith(".")) _currentNumber = _currentNumber.substring(0, _currentNumber.length - 1);
        }
        _output = _currentNumber;
        _operand = "";
      } else {
        if (_currentNumber == "0") {
          _currentNumber = buttonText;
        } else {
          _currentNumber += buttonText;
        }
        _output = _currentNumber;
      }
    });
  }

  Widget _buildButton(String text, Color textColor, Color bgColor, {int flex = 1, double fontSize = 32}) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: InkWell(
          onTap: () => _buttonPressed(text),
          borderRadius: BorderRadius.circular(20),
          child: Container(
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(color: bgColor.withOpacity(0.5), blurRadius: 12, offset: const Offset(0, 4)),
                BoxShadow(color: Colors.white.withOpacity(0.05), blurRadius: 2, offset: const Offset(-1, -1)),
              ],
            ),
            child: Center(
              child: Text(text, style: TextStyle(color: textColor, fontSize: fontSize, fontWeight: FontWeight.bold)),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const Color darkBlueBg = Color(0xFF001224);
    const Color displayBg = Color(0xFF001E36);
    const Color numberBtnColor = Color(0xFF1E3A5F);
    const Color sciBtnColor = Color(0xFF132A4A);
    const Color operatorBtnColor = Color(0xFF29A5D6);
    const Color clearBtnColor = Color(0xFFE0433E);

    return Scaffold(
      backgroundColor: darkBlueBg,
      body: Column(
        children: <Widget>[
          Expanded(
            flex: 3,
            child: Container(
              padding: const EdgeInsets.all(30),
              alignment: Alignment.bottomRight,
              decoration: const BoxDecoration(
                color: displayBg,
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(40), bottomRight: Radius.circular(40)),
                boxShadow: [BoxShadow(color: Colors.black45, blurRadius: 20, offset: Offset(0, 10))],
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerRight,
                child: Text(_output, style: const TextStyle(fontSize: 75, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            ),
          ),
          Expanded(
            flex: 7,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
              child: Column(
                children: [
                  Expanded(child: Row(children: [_buildButton("sin", Colors.white, sciBtnColor, fontSize: 20), _buildButton("cos", Colors.white, sciBtnColor, fontSize: 20), _buildButton("tan", Colors.white, sciBtnColor, fontSize: 20), _buildButton("^", Colors.white, sciBtnColor, fontSize: 24)])),
                  Expanded(child: Row(children: [_buildButton("sqrt", Colors.white, sciBtnColor, fontSize: 20), _buildButton("ln", Colors.white, sciBtnColor, fontSize: 20), _buildButton("π", Colors.white, sciBtnColor, fontSize: 24), _buildButton("e", Colors.white, sciBtnColor, fontSize: 24)])),
                  Expanded(child: Row(children: [_buildButton("7", Colors.white, numberBtnColor), _buildButton("8", Colors.white, numberBtnColor), _buildButton("9", Colors.white, numberBtnColor), _buildButton("/", Colors.white, operatorBtnColor)])),
                  Expanded(child: Row(children: [_buildButton("4", Colors.white, numberBtnColor), _buildButton("5", Colors.white, numberBtnColor), _buildButton("6", Colors.white, numberBtnColor), _buildButton("×", Colors.white, operatorBtnColor)])),
                  Expanded(child: Row(children: [_buildButton("1", Colors.white, numberBtnColor), _buildButton("2", Colors.white, numberBtnColor), _buildButton("3", Colors.white, numberBtnColor), _buildButton("-", Colors.white, operatorBtnColor)])),
                  Expanded(child: Row(children: [_buildButton("0", Colors.white, numberBtnColor, flex: 2), _buildButton(".", Colors.white, numberBtnColor), _buildButton("+", Colors.white, operatorBtnColor)])),
                  Expanded(child: Row(children: [_buildButton("C", Colors.white, clearBtnColor, flex: 2), _buildButton("=", Colors.white, operatorBtnColor, flex: 2)])),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}