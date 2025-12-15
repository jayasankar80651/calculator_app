import 'package:flutter/material.dart';

class SimpleCalculator extends StatefulWidget {
  @override
  _SimpleCalculatorState createState() => _SimpleCalculatorState();
}

class _SimpleCalculatorState extends State<SimpleCalculator> {
  String output = "0";
  String _output = "0";
  double num1 = 0.0;
  double num2 = 0.0;
  String operand = "";

  buttonPressed(String buttonText) {
    if (buttonText == "Dl") {
      _output = "0";
      num1 = 0.0;
      num2 = 0.0;
      operand = "";
    } else if (buttonText == "C") {
      if (_output.length > 1) {
        _output = _output.substring(0, _output.length - 1);
      } else {
        _output = "0";
      }
    } else if (buttonText == "=") {
      _output;
    } else if (buttonText == "+" ||
        buttonText == "-" ||
        buttonText == "/" ||
        buttonText == "x") {
      num1 = double.parse(output);
      operand = buttonText;
      _output = "0";
    } else if (buttonText == ".") {
      if (_output.contains(".")) {
        return;
      } else {
        _output = _output + buttonText;
      }
    } else if (buttonText == "Ans") {
     if (operand.isEmpty) return;
      num2 = double.parse(_output);

      if (operand == "+") {
        _output = (num1 + num2).toString();
      }
      if (operand == "-") {
        _output = (num1 - num2).toString();
      }
      if (operand == "x") {
        _output = (num1 * num2).toString();
      }
      if (operand == "/") {
        _output = (num1 / num2).toString();
      }

      num1 = 0.0;
      num2 = 0.0;
      operand = "";
    } else {
      _output = _output + buttonText;
      if (_output.startsWith("0") &&
          _output.length > 1 &&
          !_output.startsWith("0.")) {
        _output = _output.substring(1);
      }
    }

    setState(() {
      output = double.parse(_output).toStringAsFixed(2);
      if (output.endsWith(".00")) {
        output = output.substring(0, output.length - 3);
      }
    });
  }

  Widget buildButton(String buttonText) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: OutlinedButton(
          style: OutlinedButton.styleFrom(
            padding: EdgeInsets.all(24.0),
            backgroundColor: (buttonText == "C")
                ? Colors.green
                : const Color.fromARGB(255, 252, 251, 255),

            side: BorderSide(color: Colors.black),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
          ),
          child: Text(
            buttonText,
            style: TextStyle(
              fontSize: 20.0,
              fontWeight: FontWeight.bold,
              color:
                  (buttonText == "+" ||
                      buttonText == "-" ||
                      buttonText == "x" ||
                      buttonText == "/" ||
                      buttonText == "=")||
                      buttonText=="%"
                  ? Colors.blue
                  : Colors.black,
            ),
          ),
          onPressed: () => buttonPressed(buttonText),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Color.fromARGB(255, 170, 139, 222),
      appBar: AppBar(
        title: Text(
          'Calculator',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Container(
        child: Column(
          children: <Widget>[
            Container(
              alignment: Alignment.centerRight,
              padding: EdgeInsets.symmetric(vertical: 24.0, horizontal: 12.0),
              child: Row(
                children: [
                  Text(textAlign: TextAlign.start,
                    output,
                    style: TextStyle(fontSize: 48.0, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            Expanded(child: Divider()),
            Column(
              children: [
                Row(
                  children: [
                    buildButton("C"),
                    buildButton("Dl"),
                    buildButton("%"),
                    buildButton("/"),
                  ],
                ),
                Row(
                  children: [
                    buildButton("9"),
                    buildButton("8"),
                    buildButton("7"),
                    buildButton("x"),
                  ],
                ),
                Row(
                  children: [
                    buildButton("6"),
                    buildButton("5"),
                    buildButton("4"),
                    buildButton("-"),
                  ],
                ),
                Row(
                  children: [
                    buildButton("3"),
                    buildButton("2"),
                    buildButton("1"),
                    buildButton("+"),
                  ],
                ),
                Row(
                  children: [
                    buildButton("0"),
                    buildButton("."),
                    buildButton("Ans"),
                    buildButton("="),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
