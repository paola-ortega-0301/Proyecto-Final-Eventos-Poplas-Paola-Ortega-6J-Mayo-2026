class UsuarioModel {
  final String uid;
  final String nombre;
  final String correo;
  final String telefono;
  final bool isAdmin;

  UsuarioModel({
    required this.uid,
    required this.nombre,
    required this.correo,
    required this.telefono,
    required this.isAdmin,
  });

  factory UsuarioModel.fromMap(Map<String, dynamic> map, String id) {
    return UsuarioModel(
      uid: id,
      nombre: map['nombre'] ?? '',
      correo: map['correo'] ?? '',
      telefono: map['telefono'] ?? '',
      isAdmin: map['Admin'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nombre': nombre,
      'correo': correo,
      'telefono': telefono,
      'Admin': isAdmin,
    };
  }
}