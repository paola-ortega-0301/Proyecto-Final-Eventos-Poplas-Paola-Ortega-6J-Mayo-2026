import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'login_screen.dart';
import 'admin/admin_dashboard_screen.dart';
import 'usuario/usuario_navigation_screen.dart';

class MainHub extends StatelessWidget {
  const MainHub({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    // Si está validando la sesión local persistente
    if (authProvider.isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: Color(0xFF673AB7)),
        ),
      );
    }

    // Si no hay ninguna sesión activa de forma persistente
    if (authProvider.firebaseUser == null || authProvider.usuarioDatos == null) {
      return const LoginScreen();
    }

    // Bifurcación limpia según el atributo Admin cargado del Provider
    if (authProvider.usuarioDatos!.isAdmin) {
      return const AdminDashboardScreen();
    } else {
      return UsuarioNavigationScreen(usuario: authProvider.usuarioDatos!);
    }
  }
}