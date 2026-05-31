class ServicioModel {
  final String id;
  final String nombre;
  final String descripcion;
  final String categoria; // 'Infantiles', 'Musicales', 'Comida'
  final String imagenUrl; // Enlace de GitHub
  final double precio;

  ServicioModel({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.categoria,
    required this.imagenUrl,
    required this.precio,
  });

  factory ServicioModel.fromMap(Map<String, dynamic> map, String id) {
    return ServicioModel(
      id: id,
      nombre: map['nombre'] ?? '',
      descripcion: map['descripcion'] ?? '',
      categoria: map['categoria'] ?? '',
      imagenUrl: map['imagenUrl'] ?? '',
      precio: (map['precio'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nombre': nombre,
      'descripcion': descripcion,
      'categoria': categoria,
      'imagenUrl': imagenUrl,
      'precio': precio,
    };
  }
}