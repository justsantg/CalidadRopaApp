import 'package:flutter/material.dart';
import '../models/material_card.dart';
import '../models/material_model.dart';
import '../services/material_service.dart';


class ScanScreen extends StatefulWidget {
  final MaterialService materialService;

  const ScanScreen({super.key, required this.materialService});

  @override
  _ScanScreenState createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  final TextEditingController _codigoController = TextEditingController();
  String _estadoEscaneo = 'Listo para escanear';

  void _escanearCodigo() {
    final codigo = _codigoController.text.trim();
    if (codigo.isEmpty) return;

    setState(() {
      _estadoEscaneo = 'Escaneando...';
    });

    widget.materialService.escanearMarquilla(codigo);
    _codigoController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Escanear Marquilla'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _codigoController,
              decoration: InputDecoration(
                labelText: 'Ingrese código de marquilla',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.scanner),
                  onPressed: _escanearCodigo,
                ),
              ),
              onSubmitted: (_) => _escanearCodigo(),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _escanearCodigo,
              child: const Text('Escanear Código'),
            ),
            const SizedBox(height: 20),
            StreamBuilder<String>(
              stream: widget.materialService.errorStream,
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  return Text(
                    snapshot.data!,
                    style: TextStyle(
                      color: snapshot.data!.contains('Error')
                          ? Colors.red
                          : snapshot.data!.contains('éxito')
                          ? Colors.green
                          : Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                }
                return const SizedBox();
              },
            ),
            const SizedBox(height: 20),
            StreamBuilder<MaterialRopa?>(
              stream: widget.materialService.materialActualStream,
              builder: (context, snapshot) {
                if (snapshot.hasData && snapshot.data != null) {
                  return MaterialCard(material: snapshot.data!);
                }
                return const SizedBox();
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _codigoController.dispose();
    super.dispose();
  }
}