import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/usuario_model.dart';

class AuthProvider with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  User? _firebaseUser;
  UsuarioModel? _usuarioDatos;
  bool _isLoading = true;

  User? get firebaseUser => _firebaseUser;
  UsuarioModel? get usuarioDatos => _usuarioDatos;
  bool get isLoading => _isLoading;

  AuthProvider() {
    // Escucha activa de la sesión de Firebase (Persistente por defecto)
    _auth.authStateChanges().listen((User? user) async {
      _firebaseUser = user;
      if (user != null) {
        await cargarDatosUsuario(user.uid);
      } else {
        _usuarioDatos = null;
        _isLoading = false;
        notifyListeners();
      }
    });
  }

  // Carga o refresca los datos desde Firestore
  Future<void> cargarDatosUsuario(String uid) async {
    _isLoading = true;
    notifyListeners();
    try {
      var doc = await _db.collection('usuarios').doc(uid).get();
      if (doc.exists) {
        _usuarioDatos = UsuarioModel.fromMap(doc.data()!, doc.id);
      }
    } catch (e) {
      print("Error cargando datos de usuario: $e");
    }
    _isLoading = false;
    notifyListeners();
  }

  // Registro de nuevo usuario con Atributo Admin: false
  Future<bool> registrarUsuario({
    required String email,
    required String password,
    required String nombre,
    required String telefono,
  }) async {
    try {
      UserCredential res = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      if (res.user != null) {
        UsuarioModel nuevoUsuario = UsuarioModel(
          uid: res.user!.uid,
          nombre: nombre,
          correo: email,
          telefono: telefono,
          isAdmin: false, // Atributo Admin: false por defecto
        );

        // Guardar en Firestore
        await _db.collection('usuarios').doc(res.user!.uid).set(nuevoUsuario.toMap());
        return true;
      }
      return false;
    } catch (e) {
      print("Error en registro: $e");
      return false;
    }
  }

  // Login tradicional
  Future<bool> login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return true;
    } catch (e) {
      print("Error en login: $e");
      return false;
    }
  }

  // Logout definitivo
  Future<void> logout() async {
    await _auth.signOut();
  }
}