import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/colores.dart';
import '../providers/auth_provider.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _isLoading = false;

  void _intentarLogin() async {
    if (_emailCtrl.text.isEmpty || _passCtrl.text.isEmpty) return;

    setState(() => _isLoading = true);
    final exitoso = await context.read<AuthProvider>().login(
      _emailCtrl.text.trim(), 
      _passCtrl.text.trim()
    );
    setState(() => _isLoading = false);

    if (!exitoso) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error de autenticación. Verifica tus datos.')),
      );
    }
    // Si es exitoso, MainHub se dispara automáticamente de forma persistente.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: EventosColores.fondoBlanco,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Eventos Poplas',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: EventosColores.moradoPrincipal),
              ),
              const SizedBox(height: 40),
              TextField(
                controller: _emailCtrl,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Correo Electrónico',
                  focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: EventosColores.moradoPrincipal, width: 2)),
                  enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _passCtrl,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Contraseña',
                  focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: EventosColores.moradoPrincipal, width: 2)),
                  enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                ),
              ),
              const SizedBox(height: 35),
              _isLoading
                  ? const Center(child: CircularProgressIndicator(color: EventosColores.moradoPrincipal))
                  : ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: EventosColores.moradoPrincipal,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: _intentarLogin,
                      child: const Text('Iniciar Sesión', style: TextStyle(color: Colors.white, fontSize: 16)),
                    ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const RegisterScreen()),
                  );
                },
                child: const Text(
                  '¿No tienes cuenta? Regístrate aquí',
                  style: TextStyle(color: EventosColores.rosaSecundario, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}