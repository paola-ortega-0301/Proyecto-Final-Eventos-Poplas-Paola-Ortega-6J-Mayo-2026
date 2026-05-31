import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/colores.dart';
import '../../providers/carrito_provider.dart';
import 'formulario_evento_screen.dart';

class CarritoTab extends StatelessWidget {
  const CarritoTab({super.key});

  @override
  Widget build(BuildContext context) {
    final carrito = context.watch<CarritoProvider>();

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Título requerido añadido
          const Text(
            'Carrito',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: EventosColores.moradoPrincipal),
          ),
          const SizedBox(height: 15),
          Expanded(
            child: carrito.items.isEmpty
                ? const Center(child: Text('El carrito está vacío. Agrega servicios.'))
                : ListView.builder(
                    itemCount: carrito.items.length,
                    itemBuilder: (context, index) {
                      final item = carrito.items[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        child: ListTile(
                          leading: Image.network(item.imagenUrl, width: 50, height: 50, fit: BoxFit.cover, errorBuilder: (_,__,___)=>const Icon(Icons.image)),
                          title: Text(item.nombre),
                          subtitle: Text('\$${item.precio.toStringAsFixed(2)}'),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => carrito.eliminarDelCarrito(item),
                          ),
                        ),
                      );
                    },
                  ),
          ),
          if (carrito.items.isNotEmpty) ...[
            const Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Total Estimado:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('\$${carrito.total.toStringAsFixed(2)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: EventosColores.rosaSecundario)),
                ],
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: EventosColores.moradoPrincipal),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => FormularioEventoScreen(serviciosComprados: carrito.items),
                    ),
                  );
                },
                child: const Text('Hacer Compra', style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
          ]
        ],
      ),
    );
  }
}