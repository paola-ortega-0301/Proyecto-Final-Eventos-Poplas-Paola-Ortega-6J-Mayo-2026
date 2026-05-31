import 'package:flutter/material.dart';
import '../../constants/colores.dart';
import '../../models/servicio_model.dart';
import '../../services/firebase_service.dart';

class TabServicios extends StatelessWidget {
  const TabServicios({super.key});

  void _abrirFormularioServicio(BuildContext context, {ServicioModel? servicio}) {
    final firebaseService = FirebaseService();
    final formKey = GlobalKey<FormState>();

    final nomCtrl = TextEditingController(text: servicio?.nombre ?? '');
    final descCtrl = TextEditingController(text: servicio?.descripcion ?? '');
    final imgCtrl = TextEditingController(text: servicio?.imagenUrl ?? '');
    final precioCtrl = TextEditingController(text: servicio?.precio.toString() ?? '');
    String categoriaSeleccionada = servicio?.categoria ?? 'Infantiles';

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(servicio == null ? 'Agregar Servicio' : 'Editar Servicio', style: const TextStyle(color: EventosColores.moradoPrincipal)),
        content: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: nomCtrl,
                  decoration: const InputDecoration(labelText: 'Nombre'),
                  validator: (v) => v!.isEmpty ? 'Requerido' : null,
                ),
                TextFormField(
                  controller: descCtrl,
                  decoration: const InputDecoration(labelText: 'Descripción'),
                  validator: (v) => v!.isEmpty ? 'Requerido' : null,
                ),
                DropdownButtonFormField<String>(
                  value: categoriaSeleccionada,
                  decoration: const InputDecoration(labelText: 'Categoría'),
                  items: ['Infantiles', 'Musicales', 'Comida']
                      .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
                      .toList(),
                  onChanged: (v) => categoriaSeleccionada = v!,
                ),
                TextFormField(
                  controller: imgCtrl,
                  decoration: const InputDecoration(labelText: 'URL Imagen (GitHub)'),
                  validator: (v) => v!.isEmpty ? 'Requerido' : null,
                ),
                TextFormField(
                  controller: precioCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Precio (\$)'),
                  validator: (v) => double.tryParse(v ?? '') == null ? 'Ingrese un número válido' : null,
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: EventosColores.moradoPrincipal),
            onPressed: () async {
              if (formKey.currentState!.validate()) {
                final nuevoServicio = ServicioModel(
                  id: servicio?.id ?? '',
                  nombre: nomCtrl.text,
                  descripcion: descCtrl.text,
                  categoria: categoriaSeleccionada,
                  imagenUrl: imgCtrl.text,
                  precio: double.parse(precioCtrl.text),
                );

                if (servicio == null) {
                  // CREATE
                  await firebaseService.agregarServicio(nuevoServicio);
                } else {
                  // UPDATE
                  await firebaseService.editarServicio(nuevoServicio);
                }
                Navigator.pop(ctx);
              }
            },
            child: const Text('Guardar', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final firebaseService = FirebaseService();

    return Scaffold(
      backgroundColor: Colors.white,
      body: StreamBuilder<List<ServicioModel>>(
        stream: firebaseService.obtenerServicios(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: EventosColores.moradoPrincipal));
          }
          final servicios = snapshot.data ?? [];

          if (servicios.isEmpty) {
            return const Center(child: Text('No hay servicios registrados.'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: servicios.length,
            itemBuilder: (context, index) {
              final servicio = servicios[index];
              return Card(
                child: ListTile(
                  leading: Image.network(
                    servicio.imagenUrl,
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
                  ),
                  title: Text(servicio.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('Categoría: ${servicio.categoria}\nPrecio: \$${servicio.precio}'),
                  isThreeLine: true,
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () => _abrirFormularioServicio(context, servicio: servicio),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () async {
                          // DELETE
                          await firebaseService.eliminarServicio(servicio.id);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Servicio eliminado.')),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: EventosColores.moradoPrincipal,
        onPressed: () => _abrirFormularioServicio(context),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}