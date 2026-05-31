import 'package:flutter/material.dart';
import '../../constants/colores.dart';
import '../../models/usuario_model.dart';
import '../../services/firebase_service.dart';

class PerfilTab extends StatefulWidget {
  final UsuarioModel usuario;
  const PerfilTab({super.key, required this.usuario});

  @override
  State<PerfilTab> createState() => _PerfilTabState();
}

class _PerfilTabState extends State<PerfilTab> {
  late String _nombre, _telefono;

  @override
  void initState() {
    super.initState();
    _nombre = widget.usuario.nombre;
    _telefono = widget.usuario.telefono;
  }

  void _abrirEditor() {
    final nomCtrl = TextEditingController(text: _nombre);
    final telCtrl = TextEditingController(text: _telefono);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Editar Perfil'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nomCtrl, decoration: const InputDecoration(labelText: 'Nombre')),
            TextField(controller: telCtrl, decoration: const InputDecoration(labelText: 'Teléfono')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: EventosColores.moradoPrincipal),
            onPressed: () async {
              await FirebaseService().actualizarDatosUsuario(widget.usuario.uid, nomCtrl.text, telCtrl.text);
              setState(() {
                _nombre = nomCtrl.text;
                _telefono = telCtrl.text;
              });
              Navigator.pop(ctx);
            },
            child: const Text('Guardar', style: TextStyle(color: Colors.white)),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const CircleAvatar(
                radius: 60,
                backgroundColor: EventosColores.moradoPrincipal,
                child: Icon(Icons.person, size: 80, color: Colors.white),
              ),
              const SizedBox(height: 15),
              Text(_nombre, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 25),
              
              ListTile(leading: const Icon(Icons.email), title: const Text('Correo'), subtitle: Text(widget.usuario.correo)),
              ListTile(leading: const Icon(Icons.phone), title: const Text('Teléfono'), subtitle: Text(_telefono)),
              ListTile(leading: const Icon(Icons.admin_panel_settings), title: const Text('Tipo de Usuario'), subtitle: Text(widget.usuario.isAdmin ? 'Administrador' : 'Usuario Regular')),
              
              const SizedBox(height: 35),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: EventosColores.moradoPrincipal),
                  onPressed: _abrirEditor,
                  child: const Text('Editar Mis Datos', style: TextStyle(color: Colors.white)),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.red)),
                  onPressed: () async => await FirebaseService().logout(),
                  child: const Text('Cerrar Sesión', style: TextStyle(color: Colors.red)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}