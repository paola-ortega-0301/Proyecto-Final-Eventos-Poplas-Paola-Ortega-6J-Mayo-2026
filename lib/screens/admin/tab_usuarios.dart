import 'package:flutter/material.dart';
import '../../constants/colores.dart';
import '../../models/usuario_model.dart';
import '../../services/firebase_service.dart';

class TabUsuarios extends StatelessWidget {
  const TabUsuarios({super.key});

  @override
  Widget build(BuildContext context) {
    final firebaseService = FirebaseService();

    return StreamBuilder<List<UsuarioModel>>(
      stream: firebaseService.obtenerTodosUsuarios(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator(color: EventosColores.moradoPrincipal));
        }
        final usuarios = snapshot.data ?? [];

        if (usuarios.isEmpty) {
          return const Center(child: Text('No hay usuarios registrados.'));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(8),
          itemCount: usuarios.length,
          itemBuilder: (context, index) {
            final usuario = usuarios[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 4),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: EventosColores.moradoPrincipal,
                  child: Icon(Icons.person, color: Colors.white),
                ),
                title: Text(usuario.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${usuario.correo}\nTel: ${usuario.telefono}'),
                isThreeLine: true,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Admin:', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                    Switch(
                      activeColor: EventosColores.moradoPrincipal,
                      value: usuario.isAdmin,
                      onChanged: (nuevoValor) async {
                        // Cambia UNICAMENTE el atributo Admin directamente en Firestore
                        await firebaseService.actualizarAdminStatus(usuario.uid, nuevoValor);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Rol de ${usuario.nombre} actualizado.')),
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
    );
  }
}