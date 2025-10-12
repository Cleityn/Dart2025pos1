import 'package:flutter/material.dart';

void main() => runApp(CarreiraContadorApp());

class CarreiraContadorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contador de Carreiras',
      theme: ThemeData(
        primarySwatch: Colors.purple,
        fontFamily: 'Roboto',
      ),
      home: ContadorHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ContadorHomePage extends StatefulWidget {
  @override
  _ContadorHomePageState createState() => _ContadorHomePageState();
}

class _ContadorHomePageState extends State<ContadorHomePage> {
  int _carreiras = 0;

  void _incrementarCarreira() {
    setState(() {
      _carreiras++;
    });
  }

  void _resetarContador() {
    setState(() {
      _carreiras = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(height: 60),
            Text(
              'Carreiras Concluídas',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
            ),
            Text(
              '$_carreiras',
              style: TextStyle(fontSize: 80, fontWeight: FontWeight.bold, color: Colors.purple),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 40.0),
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: _incrementarCarreira,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      padding: EdgeInsets.symmetric(horizontal: 60, vertical: 20),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                    child: Text(
                      'Adicionar Carreira',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                  TextButton(
                    onPressed: _resetarContador,
                    child: Text('Resetar', style: TextStyle(color: Colors.grey)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
