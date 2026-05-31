import 'package:flutter/material.dart';
import '../../constants/colores.dart';
import '../../models/evento_model.dart';
import '../../services/firebase_service.dart';

class MisEventosTab extends StatelessWidget {
  final String usuarioId;
  const MisEventosTab({super.key, required this.usuarioId});

  @override
  Widget build(BuildContext context) {
    final firebaseService = FirebaseService();

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: StreamBuilder<List<EventoModel>>(
        stream: firebaseService.obtenerMisEventos(usuarioId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: EventosColores.moradoPrincipal));
          }
          final eventos = snapshot.data ?? [];
          final hoy = DateTime.now();

          // Separar eventos cronológicamente
          final proximos = eventos.where((e) => e.fecha.isAfter(hoy) || e.fecha.day == hoy.day && e.fecha.month == hoy.month && e.fecha.year == hoy.year).toList();
          final pasados = eventos.where((e) => e.fecha.isBefore(hoy) && !(e.fecha.day == hoy.day && e.fecha.month == hoy.month && e.fecha.year == hoy.year)).toList();

          Widget listaEventos(List<EventoModel> lista) {
            if (lista.isEmpty) return const Padding(padding: EdgeInsets.all(8.0), child: Text('No hay eventos en esta sección.'));
            return ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: lista.length,
              itemBuilder: (context, idx) {
                final ev = lista[idx];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: ListTile(
                    title: Text(ev.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('Fecha: ${ev.fecha.day}/${ev.fecha.month}/${ev.fecha.year}\nEstado: ${ev.estado.toUpperCase()}'),
                    isThreeLine: true,
                    trailing: Icon(
                      ev.estado == 'confirmado' ? Icons.check_circle : Icons.watch_later,
                      color: ev.estado == 'confirmado' ? Colors.green : Colors.orange,
                    ),
                  ),
                );
              },
            );
          }

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Próximos Eventos', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: EventosColores.moradoPrincipal)),
                const Divider(),
                listaEventos(proximos),
                const SizedBox(height: 25),
                const Text('Eventos Pasados', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey)),
                const Divider(),
                listaEventos(pasados),
              ],
            ),
          );
        },
      ),
    );
  }
}