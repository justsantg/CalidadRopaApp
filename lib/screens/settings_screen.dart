import 'package:flutter/material.dart';
import 'package:calidad_ropa_app/services/material_service.dart';

class SettingsScreen extends StatelessWidget {
  final MaterialService materialService;

  const SettingsScreen({super.key, required this.materialService});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Configuración'),
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('Información de la App'),
            subtitle: const Text('Versión 1.0.0'),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: 'Detector de Calidad de Ropa',
                applicationVersion: '1.0.0',
                children: [
                  const Text('Aplicación para detectar calidad de materiales textiles'),
                ],
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.help),
            title: const Text('Ayuda y Soporte'),
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Ayuda'),
                  content: const Text(
                    'Para usar la aplicación:\n\n'
                        '1. Escanee códigos de marquilla en la pantalla de Escaneo\n'
                        '2. Agregue materiales manualmente si no están en la base\n'
                        '3. Revise el historial de escaneos anteriores\n'
                        '4. Los materiales se califican automáticamente por calidad',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Entendido'),
                    ),
                  ],
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.delete),
            title: const Text('Limpiar Base de Datos'),
            onTap: () {
              materialService.limpiarHistorial();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Historial limpiado')),
              );
            },
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Creado con ❤️ Un producto de elevaforge',
              textAlign: TextAlign.center,
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
          ),
        ],
      ),
    );
  }
}