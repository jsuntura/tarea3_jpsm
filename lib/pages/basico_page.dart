import 'package:flutter/material.dart';

class BasicoPage extends StatelessWidget {
  const BasicoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ===== Encabezado verde con logo =====
            Container(
              width: double.infinity,
              height: 250,
              color: const Color(0xFF00C6A7),
              child: Center(
                child: SizedBox(
                  width: 100,
                  height: 105,
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      Positioned(
                        bottom: 0,
                        child: Container(
                          width: 90,
                          height: 26,
                          decoration: const BoxDecoration(
                            color: Color(0x40000000),
                            borderRadius: BorderRadius.all(
                              Radius.elliptical(90, 26),
                            ),
                          ),
                        ),
                      ),
                      // Círculo blanco con logo
                      Container(
                        width: 90,
                        height: 90,
                        padding: const EdgeInsets.all(16),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Image.network(
                          'https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/flutter.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ===== Sección de títulos =====
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Logo de Flutter',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Curso corto de aplicaciones moviles',
                          style: TextStyle(fontSize: 15, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.developer_mode, color: Colors.red, size: 28),
                  const SizedBox(width: 4),
                  const Text('41', style: TextStyle(fontSize: 18)),
                ],
              ),
            ),

            // ===== Sección de botones =====
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _boton(Icons.phone_callback, 'Telefono'),
                _boton(Icons.directions, 'Ruta'),
                _boton(Icons.system_update_tv_rounded, 'Compartir'),
              ],
            ),

            // ===== Sección de texto =====
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 25),
              child: const Text(
                'Exercitation tempor occaecat enim laborum nisi officia pariatur '
                'nostrud aliqua. Qui est mollit deserunt deserunt pariatur laboris '
                'Lorem sunt qui incididunt. Ex veniam esse ex irure adipisicing id '
                'cupidatat exercitation amet sint commodo enim. Adipisicing veniam '
                'in eu veniam consequat proident Lorem ut irure commodo duis '
                'exercitation occaecat.',
                textAlign: TextAlign.justify,
                style: TextStyle(fontSize: 13),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Botón: ícono azul con texto debajo
  Widget _boton(IconData icono, String texto) {
    return Column(
      children: [
        Icon(icono, color: Colors.blue, size: 30),
        const SizedBox(height: 6),
        Text(texto, style: const TextStyle(color: Colors.blue, fontSize: 13)),
      ],
    );
  }
}