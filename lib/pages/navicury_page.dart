import 'package:flutter/material.dart';
import 'package:reto_navegacion/pages/ajustar_page.dart';
import 'package:reto_navegacion/pages/encender_page.dart';
import 'package:reto_navegacion/widgets/tarjeta.dart';
import 'package:reto_navegacion/widgets/tarjeta_icono.dart';

class NavicuryPage extends StatelessWidget {
  const NavicuryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Navicury")),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Espacios",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Tarjeta(
                    titulo: "A",
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const AjustarPage(),
                        ),
                      );
                    },
                  ),
                  Tarjeta(
                    titulo: "B",
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const AjustarPage(),
                        ),
                      );
                    },
                  ),
                  Tarjeta(
                    titulo: "C",
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const AjustarPage(),
                        ),
                      );
                    },
                  ),
                  Tarjeta(
                    titulo: "D",
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const AjustarPage(),
                        ),
                      );
                    },
                  ),
                  Tarjeta(
                    titulo: "E",
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const AjustarPage(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            Text(
              "Equipos conectados",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 8),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 10.0,
                crossAxisSpacing: 10.0,
                padding: const EdgeInsets.all(10.0),
                children: [
                  TarjetaIcono(
                    titulo: "TV Cuarto",
                    icono: Icons.storage,
                    ancho: 150,
                    alto: 150,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const EncenderPage(),
                        ),
                      );
                    },
                  ),
                  TarjetaIcono(
                    titulo: "Refrigeradora",
                    icono: Icons.storage,
                    ancho: 150,
                    alto: 150,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const EncenderPage(),
                        ),
                      );
                    },
                  ),
                  TarjetaIcono(
                    titulo: "Puerta Sola",
                    icono: Icons.storage,
                    ancho: 150,
                    alto: 150,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const EncenderPage(),
                        ),
                      );
                    },
                  ),
                  TarjetaIcono(
                    titulo: "Cochera",
                    icono: Icons.storage,
                    ancho: 150,
                    alto: 150,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const EncenderPage(),
                        ),
                      );
                    },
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
