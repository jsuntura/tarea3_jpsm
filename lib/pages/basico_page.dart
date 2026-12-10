import 'package:flutter/material.dart';

class BasicoPage extends StatelessWidget {
  const BasicoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Imagen de encabezado
          Container(
            child: Image(
              image: NetworkImage(
                'https://img.magnific.com/vector-gratis/diseno-fondo-concepto-tecnologico-codigo-binario-virtual-futurista_1017-63454.jpg?semt=ais_hybrid&w=740&q=80',
              ),
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),
          ),

          // Sección de títulos
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Practicando con Flutter',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        // CAMBIA ESTE TEXTO POR TU NOMBRE COMPLETO
                          'Me llamo Juan Pablo Suntura Mendoza, estudiante de '
                          'desarrollo de aplicaciones móviles, me gusta aprender',
                        style: TextStyle(fontSize: 17, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.developer_mode,
                  color: Colors.indigoAccent.shade400,
                  size: 70,
                ),
              ],
            ),
          ),

          // Sección de botones
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _boton(Icons.phone_callback, 'Llamada'),
              _boton(Icons.directions, 'Dirección'),
              _boton(Icons.system_update_tv_rounded, 'Actualizar'),
            ],
          ),

          // Sección de texto
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 25),
            child: Text(
              'Exercitation tempor occaecat enim laborum nisi officia pariatur '
              'nostrud aliqua. Qui est mollit deserunt deserunt pariatur laboris '
              'Lorem sunt qui incididunt. Ex veniam esse ex irure adipisicing id '
              'cupidatat exercitation amet sint commodo enim. Adipisicing veniam '
              'in eu veniam consequat proident Lorem ut irure commodo duis '
              'exercitation occaecat.',
              textAlign: TextAlign.justify,
              style: TextStyle(fontSize: 15),
            ),
          ),
        ],
      ),
    );
  }

  // Botón: ícono azul con texto debajo
  Widget _boton(IconData icono, String texto) {
    return Column(
      children: [
        Icon(icono, color: Colors.blue, size: 34),
        SizedBox(height: 6),
        Text(texto, style: TextStyle(color: Colors.blue, fontSize: 15)),
      ],
    );
  }
}