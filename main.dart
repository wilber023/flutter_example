import 'package:flutter/material.dart';

void main() {
  runApp(CalculadoraApp());
}

class CalculadoraApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora Básica',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: CalculadoraPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CalculadoraPage extends StatefulWidget {
  @override
  _CalculadoraPageState createState() => _CalculadoraPageState();
}

class _CalculadoraPageState extends State<CalculadoraPage> {
  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();
  double _resultado = 0;

  void _calcular(String operacion) {
    double num1 = double.tryParse(_controller1.text) ?? 0;
    double num2 = double.tryParse(_controller2.text) ?? 0;

    setState(() {
      if (operacion == '+') {
        _resultado = num1 + num2;
      } else if (operacion == '-') {
        _resultado = num1 - num2;
      } else if (operacion == '*') {
        _resultado = num1 * num2;
      } else if (operacion == '/') {
        _resultado = num2 != 0 ? num1 / num2 : double.nan;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Calculadora Básica")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: _controller1,
              decoration: InputDecoration(labelText: "Número 1"),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _controller2,
              decoration: InputDecoration(labelText: "Número 2"),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),
            Wrap(
              spacing: 10,
              children: [
                ElevatedButton(onPressed: () => _calcular('+'), child: Text("+")),
                ElevatedButton(onPressed: () => _calcular('-'), child: Text("-")),
                ElevatedButton(onPressed: () => _calcular('*'), child: Text("×")),
                ElevatedButton(onPressed: () => _calcular('/'), child: Text("÷")),
              ],
            ),
            SizedBox(height: 20),
            Text("Resultado: $_resultado",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
