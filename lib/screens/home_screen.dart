import 'package:flutter/material.dart';
import '../models/material_card.dart';
import '../services/material_service.dart'; // CORREGIDO: importación relativa
import '../models/material_model.dart'; // Importación del modelo

class HomeScreen extends StatelessWidget {
  final MaterialService materialService;

  const HomeScreen({super.key, required this.materialService});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inicio - Detector de Calidad'),
      ),
      body: StreamBuilder<List<MaterialRopa>>(
        stream: materialService.materialesStream,
        builder: (context, snapshot) {
          // Manejo de estados del stream
          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final materiales = snapshot.data ?? [];

          if (materiales.isEmpty) {
            return const Center(
              child: Text(
                'No hay materiales escaneados\n\n¡Comienza a escanear códigos de marquilla o agrega materiales manualmente!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            );
          }

          return ListView.builder(
            itemCount: materiales.length,
            itemBuilder: (context, index) {
              return MaterialCard(material: materiales[index]);
            },
          );
        },
      ),
    );
  }
}