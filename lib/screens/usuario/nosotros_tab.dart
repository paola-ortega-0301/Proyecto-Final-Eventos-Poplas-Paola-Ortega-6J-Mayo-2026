import 'package:flutter/material.dart';
import '../../constants/colores.dart';

class NosotrosTab extends StatelessWidget {
  const NosotrosTab({super.key});

  Widget _buildContactoItem(IconData icon, String titulo, String contenido) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: EventosColores.rosaSecundario, size: 28),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(titulo, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: EventosColores.moradoPrincipal)),
              Text(contenido, style: const TextStyle(fontSize: 14, color: Colors.black87)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildSocialItem(String red, String cuenta) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text(
        '$red: @$cuenta',
        style: const TextStyle(fontSize: 15, fontStyle: FontStyle.italic, color: Colors.blueGrey),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Contacto', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: EventosColores.moradoPrincipal)),
          const Divider(),
          _buildContactoItem(Icons.location_on, 'Dirección', 'Av. Principal #123, Col. Centro'),
          _buildContactoItem(Icons.phone, 'Teléfono', '+52 55 1234 5678'),
          _buildContactoItem(Icons.chat, 'WhatsApp', '+52 55 8765 4321'),
          const SizedBox(height: 30),
          const Text('Síguenos en Redes', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: EventosColores.moradoPrincipal)),
          const Divider(),
          _buildSocialItem('Instagram', 'eventos_poplas'),
          _buildSocialItem('Facebook', 'EventosPoplasOficial'),
          _buildSocialItem('Twitter', 'EventosPoplas'),
        ],
      ),
    );
  }
}