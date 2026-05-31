import 'package:flutter/material.dart';
import '../../services/firebase_service.dart';
import '../../models/servicio_model.dart';
import '../../constants/colores.dart';
import 'detalle_servicio_screen.dart';

class InicioTab extends StatelessWidget {
  const InicioTab({super.key});

  @override
  Widget build(BuildContext context) {
    final firebaseService = FirebaseService();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Título requerido
          const Center(
            child: Text(
              'Bienvenido a Eventos Poplas',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: EventosColores.moradoPrincipal),
            ),
          ),
          const SizedBox(height: 15),
          
          // Foto del negocio (Enlace de red o GitHub)
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              'https://raw.githubusercontent.com/images/main/negocio_fachada.jpg', // Cambiar por tu URL real si es necesario
              width: double.infinity,
              height: 180,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 180,
                color: Colors.grey[300],
                child: const Center(child: Icon(Icons.store, size: 50, color: Colors.grey)),
              ),
            ),
          ),
          const SizedBox(height: 25),
          
          const Text(
            'Últimos Servicios Añadidos',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: EventosColores.moradoPrincipal),
          ),
          const SizedBox(height: 10),

          // StreamBuilder corregido (sin el parámetro 'child' huérfano)
          StreamBuilder<List<ServicioModel>>(
            stream: firebaseService.obtenerUltimos3Servicios(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(20.0),
                    child: CircularProgressIndicator(color: EventosColores.moradoPrincipal),
                  ),
                );
              }
              
              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 20.0),
                  child: Center(
                    child: Text(
                      'No hay servicios recientes.',
                      style: TextStyle(color: Colors.grey, fontSize: 15),
                    ),
                  ),
                );
              }

              final servicios = snapshot.data!;

              return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(), 
                itemCount: servicios.length,
                itemBuilder: (context, index) {
                  final servicio = servicios[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    elevation: 2,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap: () {
                        // Navegación explícita utilizando el context del árbol principal
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => DetalleServicioScreen(servicio: servicio),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
                        child: ListTile(
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: Image.network(
                              servicio.imagenUrl,
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => const Icon(Icons.broken_image, size: 40),
                            ),
                          ),
                          title: Text(
                            servicio.nombre, 
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text('\$${servicio.precio.toStringAsFixed(2)}'),
                          trailing: const Icon(
                            Icons.arrow_forward_ios, 
                            size: 14, 
                            color: EventosColores.moradoPrincipal,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}