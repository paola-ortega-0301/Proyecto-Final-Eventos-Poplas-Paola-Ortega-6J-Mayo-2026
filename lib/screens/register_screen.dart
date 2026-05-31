import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/colores.dart';
import '../providers/auth_provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _telefonoCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _isLoading = false;

  InputDecoration _estiloInput(String etiqueta, IconData icono) {
    return InputDecoration(
      labelText: etiqueta,
      prefixIcon: Icon(icono, color: EventosColores.moradoPrincipal),
      focusedBorder: const OutlineInputBorder(borderSide: BorderSide(color: EventosColores.moradoPrincipal, width: 2)),
      enabledBorder: const OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
      errorBorder: const OutlineInputBorder(borderSide: BorderSide(color: Colors.red)),
      focusedErrorBorder: const OutlineInputBorder(borderSide: BorderSide(color: EventosColores.moradoPrincipal, width: 2)),
    );
  }

  void _intentarRegistro() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    
    final exitoso = await context.read<AuthProvider>().registrarUsuario(
      email: _emailCtrl.text.trim(),
      password: _passCtrl.text.trim(),
      nombre: _nombreCtrl.text.trim(),
      telefono: _telefonoCtrl.text.trim(),
    );

    setState(() => _isLoading = false);

    if (exitoso) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cuenta creada con éxito')),
      );
      Navigator.pop(context); // Regresa al Login y MainHub procesa la entrada automáticamente
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error al registrar. El correo podría estar en uso.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: EventosColores.fondoBlanco,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: EventosColores.moradoPrincipal),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Crear Cuenta',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: EventosColores.moradoPrincipal),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Regístrate para comenzar a planear tus eventos',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                const SizedBox(height: 35),
                TextFormField(
                  controller: _nombreCtrl,
                  decoration: _estiloInput('Nombre Completo', Icons.person),
                  validator: (v) => v!.isEmpty ? 'Por favor ingresa tu nombre' : null,
                ),
                const SizedBox(height: 15),
                TextFormField(
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: _estiloInput('Correo Electrónico', Icons.email),
                  validator: (v) => !v!.contains('@') ? 'Ingresa un correo válido' : null,
                ),
                const SizedBox(height: 15),
                TextFormField(
                  controller: _telefonoCtrl,
                  keyboardType: TextInputType.phone,
                  decoration: _estiloInput('Número de Teléfono', Icons.phone),
                  validator: (v) => v!.isEmpty ? 'Por favor ingresa tu teléfono' : null,
                ),
                const SizedBox(height: 15),
                TextFormField(
                  controller: _passCtrl,
                  obscureText: true,
                  decoration: _estiloInput('Contraseña', Icons.lock),
                  validator: (v) => v!.length < 6 ? 'Mínimo 6 caracteres' : null,
                ),
                const SizedBox(height: 30),
                _isLoading
                    ? const Center(child: CircularProgressIndicator(color: EventosColores.moradoPrincipal))
                    : ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: EventosColores.moradoPrincipal,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        onPressed: _intentarRegistro,
                        child: const Text('Registrarse', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}