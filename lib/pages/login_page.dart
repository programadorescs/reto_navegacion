import 'package:flutter/material.dart';
import 'package:reto_navegacion/pages/navicury_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/fondo_login.jpg'), 
            fit: BoxFit.cover, 
          ),
        ),
        child: Column(
          children: [
            Expanded(flex: 1, child: Container()),
        
            Expanded(
              flex: 1,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text(
                      'Navicury',
                      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
        
                    const SizedBox(height: 20),
        
                    Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25.0),
                        side: const BorderSide(color: Colors.blueAccent, width: 3.0),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(15.0),
                          onTap: () {                           
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => const NavicuryPage(),
                              ),
                            );
                            
                          },
                          child: Column(
                            children: [
                              Image.asset(
                                'assets/images/huella_dactilar.png',
                                height: 180,
                                width: 100,
                                fit: BoxFit.cover,
                              ),                              
                            ],
                          ),
                        ),
                      ),
                    ),
        
                    const SizedBox(height: 20),
        
                    const Text(
                      'Presione la pantalla con su dedo',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
