import 'package:flutter/material.dart';
import '../services/material_service.dart'; // CORREGIDO: importación relativa
import '../models/material_model.dart';

class HistoryScreen extends StatelessWidget {
  final MaterialService materialService;

  const HistoryScreen({super.key, required this.materialService});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Historial de Escaneos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
              materialService.limpiarHistorial();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Historial limpiado')),
              );
            },
            tooltip: 'Limpiar historial',
          ),
        ],
      ),
      body: StreamBuilder<List<MaterialRopa>>(
        stream: materialService.materialesStream,
        builder: (context, snapshot) {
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
                'No hay historial de escaneos\n\nEscanea algún código de marquilla o agrega materiales manualmente para verlos aquí.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            );
          }

          return ListView.builder(
            itemCount: materiales.length,
            itemBuilder: (context, index) {
              final material = materiales[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: ListTile(
                  leading: Icon(
                    Icons.check_circle,
                    color: _getColorPorCalidad(material.porcentajeCalidad),
                  ),
                  title: Text(
                    material.nombre,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Código: ${material.codigoMarquilla}'),
                      Text('Calidad: ${material.calidad}'),
                    ],
                  ),
                  trailing: Chip(
                    label: Text(
                      '${material.porcentajeCalidad.toStringAsFixed(1)}%',
                      style: const TextStyle(color: Colors.white),
                    ),
                    backgroundColor: _getColorPorCalidad(material.porcentajeCalidad),
                  ),
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text(material.nombre),
                        content: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildInfoRow('Código', material.codigoMarquilla),
                              _buildInfoRow('Calidad', material.calidad),
                              _buildInfoRow('Puntuación', '${material.porcentajeCalidad.toStringAsFixed(1)}%'),
                              _buildInfoRow('Composición', material.composicion),
                              _buildInfoRow('Origen', material.origen),
                              _buildInfoRow('Cuidados', material.cuidados),
                              _buildInfoRow('Descripción', material.descripcion),
                              _buildInfoRow('Fecha', _formatDate(material.fechaCreacion)),
                            ],
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cerrar'),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label:',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 14),
          ),
          const Divider(),
        ],
      ),
    );
  }

  Color _getColorPorCalidad(double porcentaje) {
    if (porcentaje >= 90) return Colors.green;
    if (porcentaje >= 80) return Colors.blue.shade700;
    if (porcentaje >= 70) return Colors.orange;
    return Colors.red;
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }
}