import 'package:flutter/material.dart';
import '../models/material_model.dart';

class MaterialCard extends StatelessWidget {
  final MaterialRopa material;

  const MaterialCard({super.key, required this.material});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              material.nombre,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text('Código: ${material.codigoMarquilla}'),
            Text('Calidad: ${material.calidad}'),
            Text('Calificación: ${material.porcentajeCalidad.toStringAsFixed(1)}%'),
            const SizedBox(height: 8),
            Text(
              material.descripcion,
              style: const TextStyle(fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 8),
            Text('Composición: ${material.composicion}'),
            Text('Cuidados: ${material.cuidados}'),
            Text('Origen: ${material.origen}'),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: material.porcentajeCalidad / 100,
              backgroundColor: Colors.grey[300],
              valueColor: AlwaysStoppedAnimation<Color>(
                _getColorPorCalidad(material.porcentajeCalidad),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getColorPorCalidad(double porcentaje) {
    if (porcentaje >= 90) return Colors.green;
    if (porcentaje >= 80) return Colors.blue;
    if (porcentaje >= 70) return Colors.orange;
    return Colors.red;
  }
}