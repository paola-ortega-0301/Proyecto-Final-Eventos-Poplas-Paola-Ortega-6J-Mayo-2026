import 'package:flutter/material.dart';
import '../../constants/colores.dart';
import 'categoria_filtrada_screen.dart';

class ServiciosTab extends StatelessWidget {
  const ServiciosTab({super.key});

  Widget _buildCategoriaCircle(BuildContext context, String titulo, String emoji) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => CategoriaFiltradaScreen(categoria: titulo)),
        );
      },
      child: CircleAvatar(
        radius: 60,
        backgroundColor: EventosColores.rosaSecundario, // Círculo Rosa
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 30)), // Emoji interior
            const SizedBox(height: 4),
            Text(
              titulo,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.white), // Texto interior
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Servicios',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: EventosColores.moradoPrincipal),
          ),
          const SizedBox(height: 30),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // Fila 1: Primeras 2 categorías
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildCategoriaCircle(context, 'Infantiles', '👶'),
                    _buildCategoriaCircle(context, 'Musicales', '🎵'),
                  ],
                ),
                const SizedBox(height: 30),
                // Fila 2: Tercera categoría centrada
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildCategoriaCircle(context, 'Comida', '🍔'),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}