import 'package:flutter/material.dart';
import '../../constants/colores.dart';
import '../../models/servicio_model.dart';
import '../../services/firebase_service.dart';
import '../../widgets/encabezado_app.dart';
import 'detalle_servicio_screen.dart';

class CategoriaFiltradaScreen extends StatelessWidget {
  final String categoria;
  const CategoriaFiltradaScreen({super.key, required this.categoria});

  @override
  Widget build(BuildContext context) {
    final firebaseService = FirebaseService();

    return Scaffold(
      appBar: const EncabezadoApp(),
      backgroundColor: EventosColores.fondoBlanco,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Título de la categoría
            Text(
              categoria,
              style: const TextStyle(
                fontSize: 26, 
                fontWeight: FontWeight.bold, 
                color: EventosColores.moradoPrincipal
              ),
            ),
            const SizedBox(height: 15),
            Expanded(
              child: StreamBuilder<List<ServicioModel>>(
                stream: firebaseService.obtenerServicios(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator(color: EventosColores.moradoPrincipal));
                  }
                  
                  // Filtrar localmente por la categoría seleccionada
                  final serviciosFiltrados = snapshot.data?.where((s) => s.categoria == categoria).toList() ?? [];

                  if (serviciosFiltrados.isEmpty) {
                    return const Center(child: Text('No hay servicios disponibles en esta categoría.'));
                  }

                  return GridView.builder(
                    itemCount: serviciosFiltrados.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.75,
                    ),
                    itemBuilder: (context, index) {
                      final servicio = serviciosFiltrados[index];
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => DetalleServicioScreen(servicio: servicio)),
                          );
                        },
                        child: Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                                  child: Image.network(
                                    servicio.imagenUrl,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => const Icon(Icons.broken_image, size: 50),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      servicio.nombre,
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '\$${servicio.precio.toStringAsFixed(2)}',
                                      style: const TextStyle(color: EventosColores.moradoPrincipal, fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}