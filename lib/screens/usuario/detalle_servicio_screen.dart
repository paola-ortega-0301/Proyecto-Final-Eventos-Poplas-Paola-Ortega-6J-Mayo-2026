import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/colores.dart';
import '../../models/servicio_model.dart';
import '../../providers/carrito_provider.dart';
import '../../widgets/encabezado_app.dart';
import 'formulario_evento_screen.dart';

class DetalleServicioScreen extends StatelessWidget {
  final ServicioModel servicio;
  const DetalleServicioScreen({super.key, required this.servicio});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const EncabezadoApp(),
      backgroundColor: EventosColores.fondoBlanco,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              servicio.imagenUrl,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 250, 
                color: Colors.grey, 
                child: Icon(Icons.broken_image, size: 80, color: Colors.white)
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    servicio.nombre,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: EventosColores.moradoPrincipal),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '\$${servicio.precio.toStringAsFixed(2)}',
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: EventosColores.rosaSecundario),
                  ),
                  const SizedBox(height: 15),
                  const Text('Descripción:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 5),
                  Text(servicio.descripcion, style: const TextStyle(fontSize: 15, color: Colors.black87, height: 1.4)),
                  const SizedBox(height: 40),
                  
                  // Botón Crear Evento (Compra directa de 1 solo servicio)
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: EventosColores.moradoPrincipal,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => FormularioEventoScreen(serviciosComprados: [servicio]),
                          ),
                        );
                      },
                      child: const Text('Crear Evento', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const SizedBox(height: 15),
                  
                  // Botón Agregar al Carrito
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: EventosColores.moradoPrincipal, width: 2),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () {
                        context.read<CarritoProvider>().agregarAlCarrito(servicio);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Servicio agregado al carrito con éxito')),
                        );
                      },
                      child: const Text('Agregar al Carrito', style: TextStyle(color: EventosColores.moradoPrincipal, fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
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