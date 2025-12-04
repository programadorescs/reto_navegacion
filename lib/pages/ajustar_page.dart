import 'package:flutter/material.dart';
import 'package:reto_navegacion/widgets/slider_personalizado.dart';

class AjustarPage extends StatelessWidget {
  const AjustarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Configuracion")),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Ajustar", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),),
            SizedBox(height: 16,),
            SliderPersonalizado(titulo: "Luz",),
            SliderPersonalizado(titulo: "Luz",),
          ],
        ),
      ),
    );
  }
}
