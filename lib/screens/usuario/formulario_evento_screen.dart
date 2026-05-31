import 'package:flutter/material.dart';
import '../../constants/colores.dart';
import '../../models/servicio_model.dart';
import '../../widgets/encabezado_app.dart';
import 'pantalla_pago_screen.dart';

class FormularioEventoScreen extends StatefulWidget {
  final List<ServicioModel> serviciosComprados;
  const FormularioEventoScreen({super.key, required this.serviciosComprados});

  @override
  State<FormularioEventoScreen> createState() => _FormularioEventoScreenState();
}

class _FormularioEventoScreenState extends State<FormularioEventoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreCtrl = TextEditingController();
  final _horarioCtrl = TextEditingController();
  final _personasCtrl = TextEditingController();
  final _direccionCtrl = TextEditingController();
  DateTime? _fechaSeleccionada;

  InputDecoration _estiloInput(String etiqueta) {
    return InputDecoration(
      labelText: etiqueta,
      labelStyle: const TextStyle(color: Colors.grey),
      focusedBorder: const OutlineInputBorder(borderSide: BorderSide(color: EventosColores.moradoPrincipal, width: 2)),
      enabledBorder: const OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
      errorBorder: const OutlineInputBorder(borderSide: BorderSide(color: Colors.red)),
      focusedErrorBorder: const OutlineInputBorder(borderSide: BorderSide(color: EventosColores.moradoPrincipal, width: 2)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const EncabezadoApp(),
      backgroundColor: EventosColores.fondoBlanco,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Crear Evento',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: EventosColores.moradoPrincipal),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _nombreCtrl,
                decoration: _estiloInput('Nombre del Evento'),
                validator: (v) => v!.isEmpty ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 15),
              
              // Selector de Fecha
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.grey),
                  minimumSize: const Size(double.infinity, 54),
                  alignment: Alignment.centerLeft,
                ),
                icon: const Icon(Icons.calendar_today, color: EventosColores.moradoPrincipal),
                label: Text(
                  _fechaSeleccionada == null 
                      ? 'Seleccionar Fecha' 
                      : 'Fecha: ${_fechaSeleccionada!.day}/${_fechaSeleccionada!.month}/${_fechaSeleccionada!.year}',
                  style: const TextStyle(color: Colors.black87, fontSize: 16),
                ),
                onPressed: () async {
                  DateTime? picker = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2030),
                  );
                  if (picker != null) setState(() => _fechaSeleccionada = picker);
                },
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _horarioCtrl,
                decoration: _estiloInput('Horario (ej. 4:00 PM - 10:00 PM)'),
                validator: (v) => v!.isEmpty ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _personasCtrl,
                keyboardType: TextInputType.number,
                decoration: _estiloInput('Cantidad de personas'),
                validator: (v) => v!.isEmpty ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _direccionCtrl,
                maxLines: 2,
                decoration: _estiloInput('Dirección del evento'),
                validator: (v) => v!.isEmpty ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 35),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: EventosColores.moradoPrincipal),
                  onPressed: () {
                    if (_formKey.currentState!.validate() && _fechaSeleccionada != null) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PantallaPagoScreen(
                            nombre: _nombreCtrl.text,
                            fecha: _fechaSeleccionada!,
                            horario: _horarioCtrl.text,
                            personas: int.parse(_personasCtrl.text),
                            direccion: _direccionCtrl.text,
                            serviciosIds: widget.serviciosComprados.map((s) => s.id).toList(),
                          ),
                        ),
                      );
                    } else if (_fechaSeleccionada == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Por favor, selecciona una fecha.')),
                      );
                    }
                  },
                  child: const Text('Aceptar y Pagar', style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}