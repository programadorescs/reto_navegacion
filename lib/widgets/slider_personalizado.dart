import 'package:flutter/material.dart';

class SliderPersonalizado extends StatefulWidget {
  final String titulo;

  const SliderPersonalizado({super.key, required this.titulo});

  @override
  State<SliderPersonalizado> createState() => _SliderPersonalizadoState();
}

class _SliderPersonalizadoState extends State<SliderPersonalizado> {
  double _valorActual = 50.0;

  @override
  Widget build(BuildContext context) {
    // 16
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.titulo,
            style: const TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 5),

          Row(
            children: [
              Expanded(
                child: Slider(
                  value: _valorActual,
                  min: 0,
                  max: 100,
                  divisions: 10,
                  label: _valorActual.round().toString(),
                  activeColor: Colors.blue,
                  inactiveColor: Colors.blue.withOpacity(0.3),
                  onChanged: (double nuevoValor) {
                    setState(() {
                      _valorActual = nuevoValor;
                    });
                  },
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('0', style: TextStyle(color: Colors.blue, fontSize: 14.0)),

                Text(
                  _valorActual.round().toString(),
                  style: const TextStyle(
                    fontSize: 16.0,
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  '100',
                  style: TextStyle(color: Colors.blue, fontSize: 14.0),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
