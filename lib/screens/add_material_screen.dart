import 'package:flutter/material.dart';
import '../services/material_service.dart';
import '../models/material_model.dart'; // ¡ESTA IMPORTACIÓN FALTABA!

class AddMaterialScreen extends StatefulWidget {
  final MaterialService materialService;

  const AddMaterialScreen({super.key, required this.materialService});

  @override
  _AddMaterialScreenState createState() => _AddMaterialScreenState();
}

class _AddMaterialScreenState extends State<AddMaterialScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _codigoController = TextEditingController();
  final _composicionController = TextEditingController();
  final _cuidadosController = TextEditingController();
  String _origenSeleccionado = 'Natural';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agregar Material Manualmente'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(
                  labelText: 'Nombre del material',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingrese el nombre';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _codigoController,
                decoration: const InputDecoration(
                  labelText: 'Código de marquilla',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingrese el código';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _composicionController,
                decoration: const InputDecoration(
                  labelText: 'Composición (ej: 80% Algodón, 20% Poliéster)',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingrese la composición';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _cuidadosController,
                decoration: const InputDecoration(
                  labelText: 'Instrucciones de cuidado',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingrese los cuidados';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _origenSeleccionado,
                decoration: const InputDecoration(
                  labelText: 'Origen del material',
                  border: OutlineInputBorder(),
                ),
                items: ['Natural', 'Sintético', 'Mixto']
                    .map((origen) => DropdownMenuItem(
                  value: origen,
                  child: Text(origen),
                ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _origenSeleccionado = value!;
                  });
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _agregarMaterial,
                child: const Text('Agregar Material'),
              ),
              const SizedBox(height: 16),
              // Agregar un stream builder para mostrar mensajes de error/éxito
              StreamBuilder<String>(
                stream: widget.materialService.errorStream,
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    return Text(
                      snapshot.data!,
                      style: TextStyle(
                        color: snapshot.data!.contains('Error')
                            ? Colors.red
                            : Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    );
                  }
                  return const SizedBox();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _agregarMaterial() {
    if (_formKey.currentState!.validate()) {
      widget.materialService.agregarMaterialManual(
        nombre: _nombreController.text,
        codigoMarquilla: _codigoController.text,
        composicion: _composicionController.text,
        cuidados: _cuidadosController.text,
        origen: _origenSeleccionado,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Material agregado exitosamente')),
      );

      // Limpiar formulario
      _nombreController.clear();
      _codigoController.clear();
      _composicionController.clear();
      _cuidadosController.clear();

      // Resetear el dropdown
      setState(() {
        _origenSeleccionado = 'Natural';
      });
    }
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _codigoController.dispose();
    _composicionController.dispose();
    _cuidadosController.dispose();
    super.dispose();
  }
}