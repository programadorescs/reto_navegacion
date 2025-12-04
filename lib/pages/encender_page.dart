import 'package:flutter/material.dart';
import 'package:reto_navegacion/widgets/text_row.dart';

class EncenderPage extends StatefulWidget {
  const EncenderPage({super.key});

  @override
  State<EncenderPage> createState() => _EncenderPageState();
}

class _EncenderPageState extends State<EncenderPage> {
  bool _isEncendido = false;

  @override
  Widget build(BuildContext context) {
    final String buttonText = _isEncendido ? "Apagar" : "Encender";

    return Scaffold(
      appBar: AppBar(title: Text("Operacion")),
      body: Column(
        children: [
          TextRow(label: "Fabricante:", description: "Refrigeradora"),
          TextRow(label: "Modelo:", description: "TP-KINT"),
          TextRow(label: "MAC:", description: "30:40:FC:30:PT:40"),
          SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: () {
                setState(() {
                  _isEncendido = !_isEncendido;
                });
              }, child: Text(buttonText)),
            ),
          ),
        ],
      ),
    );
  }
}
