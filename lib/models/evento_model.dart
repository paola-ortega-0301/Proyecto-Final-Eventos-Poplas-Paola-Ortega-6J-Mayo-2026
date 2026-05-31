import 'package:cloud_firestore/cloud_firestore.dart';

class EventoModel {
  final String id;
  final String usuarioId;
  final String nombre;
  final DateTime fecha;
  final String horario;
  final int cantidadPersonas;
  final String direccion;
  final String estado; // 'pendiente' o 'confirmado'
  final List<String> serviciosIds;

  EventoModel({
    required this.id,
    required this.usuarioId,
    required this.nombre,
    required this.fecha,
    required this.horario,
    required this.cantidadPersonas,
    required this.direccion,
    required this.estado,
    required this.serviciosIds,
  });

  factory EventoModel.fromMap(Map<String, dynamic> map, String id) {
    return EventoModel(
      id: id,
      usuarioId: map['usuarioId'] ?? '',
      nombre: map['nombre'] ?? '',
      fecha: (map['fecha'] as Timestamp).toDate(),
      horario: map['horario'] ?? '',
      cantidadPersonas: map['cantidadPersonas'] ?? 0,
      direccion: map['direccion'] ?? '',
      estado: map['estado'] ?? 'pendiente',
      serviciosIds: List<String>.from(map['serviciosIds'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'usuarioId': usuarioId,
      'nombre': nombre,
      'fecha': Timestamp.fromDate(fecha),
      'horario': horario,
      'cantidadPersonas': cantidadPersonas,
      'direccion': direccion,
      'estado': estado,
      'serviciosIds': serviciosIds,
    };
  }
}