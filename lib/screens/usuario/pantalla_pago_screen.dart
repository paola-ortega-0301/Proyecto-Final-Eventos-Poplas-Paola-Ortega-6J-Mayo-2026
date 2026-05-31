import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/colores.dart';
import '../../models/evento_model.dart';
import '../../providers/carrito_provider.dart';
import '../../services/firebase_service.dart';
import '../../widgets/encabezado_app.dart';

class PantallaPagoScreen extends StatefulWidget {
  final String nombre;
  final DateTime fecha;
  final String horario;
  final int personas;
  final String direccion;
  final List<String> serviciosIds;

  const PantallaPagoScreen({
    super.key,
    required this.nombre,
    required this.fecha,
    required this.horario,
    required this.personas,
    required this.direccion,
    required this.serviciosIds,
  });

  @override
  State<PantallaPagoScreen> createState() => _PantallaPagoScreenState();
}

class _PantallaPagoScreenState extends State<PantallaPagoScreen> {
  final _formKey = GlobalKey<FormState>();
  String _tarjetaSeleccionada = 'Visa';
  bool _procesando = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const EncabezadoApp(),
      backgroundColor: EventosColores.fondoBlanco,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Método de Pago', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: EventosColores.moradoPrincipal)),
              const SizedBox(height: 15),
              DropdownButtonFormField<String>(
                value: _tarjetaSeleccionada,
                decoration: const InputDecoration(labelText: 'Tipo de Tarjeta', enabledBorder: OutlineInputBorder()),
                items: ['Visa', 'Mastercard', 'American Express'].map((tipo) => 
                  DropdownMenuItem(value: tipo, child: Text(tipo))
                ).toList(),
                onChanged: (v) => setState(() => _tarjetaSeleccionada = v!),
              ),
              const SizedBox(height: 20),
              TextFormField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Número de Tarjeta (16 dígitos)', focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: EventosColores.moradoPrincipal))),
                validator: (v) => v!.length != 16 ? 'Deben ser 16 dígitos' : null,
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      decoration: const InputDecoration(labelText: 'Vencimiento (MM/AA)', focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: EventosColores.moradoPrincipal))),
                      validator: (v) => v!.isEmpty ? 'Requerido' : null,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: TextFormField(
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'CVV', focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: EventosColores.moradoPrincipal))),
                      validator: (v) => v!.length != 3 ? '3 dígitos' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              _procesando
                  ? const Center(child: CircularProgressIndicator(color: EventosColores.moradoPrincipal))
                  : SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: EventosColores.moradoPrincipal),
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            setState(() => _procesando = true);
                            
                            final uid = FirebaseAuth.instance.currentUser!.uid;
                            final nuevoEvento = EventoModel(
                              id: '',
                              usuarioId: uid,
                              nombre: widget.nombre,
                              fecha: widget.fecha,
                              horario: widget.horario,
                              cantidadPersonas: widget.personas,
                              direccion: widget.direccion,
                              estado: 'pendiente',
                              serviciosIds: widget.serviciosIds,
                            );

                            await FirebaseService().crearEvento(nuevoEvento);
                            context.read<CarritoProvider>().vaciarCarrito(); // Limpia por si venía de carrito

                            setState(() => _procesando = false);
                            
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (ctx) => AlertDialog(
                                title: const Text('¡Pago Exitoso!'),
                                content: const Text('Tu evento ha sido creado y se encuentra pendiente de confirmación.'),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.of(ctx).pop();
                                      Navigator.of(context).popUntil((route) => route.isFirst);
                                    },
                                    child: const Text('OK', style: TextStyle(color: EventosColores.moradoPrincipal)),
                                  )
                                ],
                              ),
                            );
                          }
                        },
                        child: const Text('Finalizar Pago', style: TextStyle(color: Colors.white, fontSize: 16)),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}