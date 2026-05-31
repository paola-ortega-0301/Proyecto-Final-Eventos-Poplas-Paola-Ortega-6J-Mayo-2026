import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/usuario_model.dart';
import '../models/servicio_model.dart';
import '../models/evento_model.dart';

class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // --- AUTENTICACIÓN ---
  Stream<User?> get usuarioSesion => _auth.authStateChanges();

  Future<UserCredential?> login(String email, String password) async {
    try {
      return await _auth.signInWithEmailAndPassword(email: email, password: password);
    } catch (e) {
      print("Error Login: $e");
      return null;
    }
  }

  Future<void> logout() async => await _auth.signOut();

  // --- USUARIOS ---
  Future<UsuarioModel?> obtenerDatosUsuario(String uid) async {
    var doc = await _db.collection('usuarios').doc(uid).get();
    if (doc.exists) {
      return UsuarioModel.fromMap(doc.data()!, doc.id);
    }
    return null;
  }

  Stream<List<UsuarioModel>> obtenerTodosUsuarios() {
    return _db.collection('usuarios').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => UsuarioModel.fromMap(doc.data(), doc.id)).toList());
  }

  Future<void> actualizarAdminStatus(String uid, bool isAdmin) async {
    await _db.collection('usuarios').doc(uid).update({'Admin': isAdmin});
  }

  Future<void> actualizarDatosUsuario(String uid, String nombre, String telefono) async {
    await _db.collection('usuarios').doc(uid).update({
      'nombre': nombre,
      'telefono': telefono,
    });
  }

  // --- SERVICIOS ---
  Stream<List<ServicioModel>> obtenerServicios() {
    return _db.collection('servicios').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => ServicioModel.fromMap(doc.data(), doc.id)).toList());
  }

  Stream<List<ServicioModel>> obtenerUltimos3Servicios() {
    return _db.collection('servicios').limit(3).snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => ServicioModel.fromMap(doc.data(), doc.id)).toList());
  }

  Future<void> agregarServicio(ServicioModel servicio) async {
    await _db.collection('servicios').add(servicio.toMap());
  }

  Future<void> editarServicio(ServicioModel servicio) async {
    await _db.collection('servicios').doc(servicio.id).update(servicio.toMap());
  }

  Future<void> eliminarServicio(String id) async {
    await _db.collection('servicios').doc(id).delete();
  }

  // --- EVENTOS ---
  Stream<List<EventoModel>> obtenerMisEventos(String uid) {
    return _db.collection('eventos').where('usuarioId', isEqualTo: uid).snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => EventoModel.fromMap(doc.data(), doc.id)).toList());
  }

  Stream<List<EventoModel>> obtenerTodosEventos() {
    return _db.collection('eventos').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => EventoModel.fromMap(doc.data(), doc.id)).toList());
  }

  Future<void> crearEvento(EventoModel evento) async {
    await _db.collection('eventos').add(evento.toMap());
  }

  Future<void> actualizarEventoAdmin(String id, DateTime fecha, String estado) async {
    await _db.collection('eventos').doc(id).update({
      'fecha': Timestamp.fromDate(fecha),
      'estado': estado,
    });
  }
}