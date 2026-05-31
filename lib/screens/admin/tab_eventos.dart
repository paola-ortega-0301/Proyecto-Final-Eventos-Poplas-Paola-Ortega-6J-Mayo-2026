import 'package:flutter/material.dart';
import '../../constants/colores.dart';
import '../../models/evento_model.dart';
import '../../services/firebase_service.dart';

class TabEventos extends StatelessWidget {
  const TabEventos({super.key});

  void _modificarEvento(BuildContext context, EventoModel evento) {
    final firebaseService = FirebaseService();
    DateTime fechaModificada = evento.fecha;
    String estadoModificado = evento.estado;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Gestionar Evento', style: TextStyle(color: EventosColores.moradoPrincipal)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Modificar Fecha
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                icon: const Icon(Icons.calendar_today, color: EventosColores.moradoPrincipal),
                label: Text('Fecha: ${fechaModificada.day}/${fechaModificada.month}/${fechaModificada.year}'),
                onPressed: () async {
                  DateTime? picker = await showDatePicker(
                    context: context,
                    initialDate: fechaModificada,
                    firstDate: DateTime.now().subtract(const Duration(days: 365)),
                    lastDate: DateTime(2030),
                  );
                  if (picker != null) {
                    setDialogState(() => fechaModificada = picker);
                  }
                },
              ),
              const SizedBox(height: 15),
              // Modificar Estado
              DropdownButtonFormField<String>(
                value: estadoModificado,
                decoration: const InputDecoration(labelText: 'Estado del Evento'),
                items: ['pendiente', 'confirmado'].map((est) => 
                  DropdownMenuItem(value: est, child: Text(est.toUpperCase()))
                ).toList(),
                onChanged: (v) => setDialogState(() => estadoModificado = v!),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: EventosColores.moradoPrincipal),
              onPressed: () async {
                // Actualiza estrictamente Fecha y Estado en la Base de Datos
                await firebaseService.actualizarEventoAdmin(evento.id, fechaModificada, estadoModificado);
                Navigator.pop(ctx);
              },
              child: const Text('Actualizar', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final firebaseService = FirebaseService();

    return StreamBuilder<List<EventoModel>>(
      stream: firebaseService.obtenerTodosEventos(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator(color: EventosColores.moradoPrincipal));
        }
        final eventos = snapshot.data ?? [];

        if (eventos.isEmpty) {
          return const Center(child: Text('No hay eventos registrados.'));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(8),
          itemCount: eventos.length,
          itemBuilder: (context, index) {
            final evento = eventos[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 4),
              child: ListTile(
                title: Text(evento.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(
                  'Fecha: ${evento.fecha.day}/${evento.fecha.month}/${evento.fecha.year}\n'
                  'Horario: ${evento.horario}\n'
                  'Dirección: ${evento.direccion}\n'
                  'Estado: ${evento.estado.toUpperCase()}',
                ),
                isThreeLine: true,
                trailing: IconButton(
                  icon: const Icon(Icons.gavel, color: EventosColores.moradoPrincipal),
                  onPressed: () => _modificarEvento(context, evento),
                ),
              ),
            );
          },
        );
      },
    );
  }
}