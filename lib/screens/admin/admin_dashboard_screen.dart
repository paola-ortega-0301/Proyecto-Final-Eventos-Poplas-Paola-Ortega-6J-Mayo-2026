import 'package:flutter/material.dart';
import '../../constants/colores.dart';
import '../../services/firebase_service.dart';
import '../../widgets/encabezado_app.dart';
import 'tab_usuarios.dart';
import 'tab_servicios.dart';
import 'tab_eventos.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: EventosColores.rosaSecundario,
          centerTitle: true,
          title: const Text(
            'Eventos Poplas - Admin',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout, color: Colors.white),
              onPressed: () async => await FirebaseService().logout(),
            ),
          ],
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: [
              Tab(icon: Icon(Icons.people), text: 'Usuarios'),
              Tab(icon: Icon(Icons.design_services), text: 'Servicios'),
              Tab(icon: Icon(Icons.event), text: 'Eventos'),
            ],
          ),
        ),
        backgroundColor: EventosColores.fondoBlanco,
        body: const TabBarView(
          children: [
            TabUsuarios(),
            TabServicios(),
            TabEventos(),
          ],
        ),
      ),
    );
  }
}