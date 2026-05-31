import 'package:flutter/material.dart';
import '../../constants/colores.dart';
import '../../models/usuario_model.dart';
import '../../widgets/encabezado_app.dart';
import 'inicio_tab.dart';
import 'nosotros_tab.dart';
import 'servicios_tab.dart';
import 'mis_eventos_tab.dart';
import 'perfil_tab.dart';
import 'carrito_tab.dart';

class UsuarioNavigationScreen extends StatefulWidget {
  final UsuarioModel usuario;
  const UsuarioNavigationScreen({super.key, required this.usuario});

  @override
  State<UsuarioNavigationScreen> createState() => _UsuarioNavigationScreenState();
}

class _UsuarioNavigationScreenState extends State<UsuarioNavigationScreen> {
  int _currentIndex = 0;

  late final List<Widget> _paginas;

  @override
  void initState() {
    super.initState();
    _paginas = [
      const InicioTab(),
      const NosotrosTab(),
      const ServiciosTab(),
      MisEventosTab(usuarioId: widget.usuario.uid),
      PerfilTab(usuario: widget.usuario),
      const CarritoTab(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const EncabezadoApp(), // Encabezado rosa unificado
      body: _paginas[_currentIndex],
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          canvasColor: EventosColores.rosaSecundario, // Menú de navegación rosa
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white70,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
            BottomNavigationBarItem(icon: Icon(Icons.info), label: 'Nosotros'),
            BottomNavigationBarItem(icon: Icon(Icons.design_services), label: 'Servicios'),
            BottomNavigationBarItem(icon: Icon(Icons.event), label: 'Mis Eventos'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
            BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Carrito'),
          ],
        ),
      ),
    );
  }
}