import 'package:flutter/material.dart';

class TarjetaIcono extends StatelessWidget {
  final String titulo;
  final IconData icono;
  final double ancho;
  final double alto;
  final double tamanoLetra;
  final VoidCallback? onTap;

  const TarjetaIcono({
    super.key,
    required this.titulo,
    required this.icono,
    this.ancho = 150.0,
    this.alto = 150.0,
    this.tamanoLetra = 16.0,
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
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icono, size: alto * 0.35, color: Colors.blueAccent),

                const SizedBox(height: 4),

                Text(
                  titulo,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: tamanoLetra,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueAccent,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
