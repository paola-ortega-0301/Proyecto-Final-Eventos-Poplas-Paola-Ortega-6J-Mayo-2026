import 'package:flutter/material.dart';
import '../constants/colores.dart';

class EncabezadoApp extends StatelessWidget implements PreferredSizeWidget {
  const EncabezadoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: EventosColores.moradoPrincipal,
      centerTitle: true,
      title: const Text(
        'Eventos Poplas',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 22,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}