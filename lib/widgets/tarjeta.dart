import 'package:flutter/material.dart';

class Tarjeta extends StatelessWidget {
  final String titulo;
  final double ancho;
  final double alto;
  final double tamanoLetra;
  final VoidCallback? onTap;

  const Tarjeta({
    super.key,
    required this.titulo,
    this.ancho = 100.0,
    this.alto = 100.0,
    this.tamanoLetra = 30.0,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: ancho,
      height: alto,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.0),
          side: const BorderSide(color: Colors.grey, width: 1.0),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(15.0),
          child: Center(
            child: Text(
              titulo,
              style: TextStyle(
                fontSize: tamanoLetra,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
