import 'dart:async';
import 'dart:math';
import '../models/material_model.dart';

class MaterialService {
  // Stream Controllers
  final StreamController<List<MaterialRopa>> _materialesController =
  StreamController<List<MaterialRopa>>.broadcast();

  final StreamController<MaterialRopa?> _materialActualController =
  StreamController<MaterialRopa?>.broadcast();

  final StreamController<String> _errorController =
  StreamController<String>.broadcast();

  final StreamController<int> _navigationController =
  StreamController<int>.broadcast();

  List<MaterialRopa> _materialesBase = [];
  List<MaterialRopa> _materialesEscaneados = [];
  String _estadoEscaneo = 'Listo para escanear';

  // Streams públicos
  Stream<List<MaterialRopa>> get materialesStream => _materialesController.stream;
  Stream<MaterialRopa?> get materialActualStream => _materialActualController.stream;
  Stream<String> get errorStream => _errorController.stream;
  Stream<int> get navigationStream => _navigationController.stream;

  String get estadoEscaneo => _estadoEscaneo;

  MaterialService() {
    _cargarMaterialesIniciales();
  }

  void _cargarMaterialesIniciales() {
    _materialesBase = [
      _crearMaterial(
        nombre: "Algodón 100%",
        codigoMarquilla: "CT100",
        composicion: "100% Algodón",
        cuidados: "Lavable a máquina, secar al aire",
        origen: "Natural",
      ),
      _crearMaterial(
        nombre: "Poliéster 80% - Algodón 20%",
        codigoMarquilla: "P80C20",
        composicion: "80% Poliéster, 20% Algodón",
        cuidados: "Lavable a máquina, secado rápido",
        origen: "Mixto",
      ),
      _crearMaterial(
        nombre: "Lana Merino 100%",
        codigoMarquilla: "LM100",
        composicion: "100% Lana Merino",
        cuidados: "Lavado en seco recomendado",
        origen: "Natural",
      ),
      _crearMaterial(
        nombre: "Seda Natural",
        codigoMarquilla: "SD100",
        composicion: "100% Seda",
        cuidados: "Lavado delicado a mano",
        origen: "Natural",
      ),
    ];

    _materialesController.add(List.from(_materialesBase));
  }

  MaterialRopa _crearMaterial({
    required String nombre,
    required String codigoMarquilla,
    required String composicion,
    required String cuidados,
    required String origen,
  }) {
    final porcentaje = _calcularPorcentajeCalidad(composicion);

    return MaterialRopa(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      nombre: nombre,
      codigoMarquilla: codigoMarquilla.toUpperCase(),
      calidad: _determinarCalidad(porcentaje),
      descripcion: _generarDescripcion(composicion, origen),
      imagenUrl: "",
      porcentajeCalidad: porcentaje,
      fechaCreacion: DateTime.now(),
      composicion: composicion,
      cuidados: cuidados,
      origen: origen,
    );
  }

  double _calcularPorcentajeCalidad(String composicion) {
    if (composicion.contains("100% Algodón")) return 95.0;
    if (composicion.contains("100% Lana")) return 90.0;
    if (composicion.contains("100% Seda")) return 92.0;
    if (composicion.contains("Algodón") && composicion.contains("Poliéster")) {
      if (composicion.contains("80%")) return 85.0;
      if (composicion.contains("60%")) return 75.0;
      return 70.0;
    }
    if (composicion.contains("Sintético")) return 65.0;
    return Random().nextDouble() * 30 + 65; // 65-95%
  }

  String _determinarCalidad(double porcentaje) {
    if (porcentaje >= 90) return "Excelente";
    if (porcentaje >= 80) return "Muy Buena";
    if (porcentaje >= 70) return "Buena";
    if (porcentaje >= 60) return "Regular";
    return "Baja";
  }

  String _generarDescripcion(String composicion, String origen) {
    if (origen == "Natural") {
      return "Material natural de alta calidad, biodegradable y sostenible. ${composicion.toLowerCase()}.";
    } else if (origen == "Sintético") {
      return "Material sintético durable y de fácil mantenimiento. ${composicion.toLowerCase()}.";
    }
    return "Mezcla equilibrada de materiales naturales y sintéticos. ${composicion.toLowerCase()}.";
  }

  // Método para agregar nuevo material manualmente
  void agregarMaterialManual({
    required String nombre,
    required String codigoMarquilla,
    required String composicion,
    required String cuidados,
    required String origen,
  }) {
    try {
      final nuevoMaterial = _crearMaterial(
        nombre: nombre,
        codigoMarquilla: codigoMarquilla,
        composicion: composicion,
        cuidados: cuidados,
        origen: origen,
      );

      _materialesBase.add(nuevoMaterial);
      _materialesController.add(List.from(_materialesBase));
      _errorController.add("Material agregado exitosamente");

    } catch (e) {
      _errorController.add("Error al agregar material: ${e.toString()}");
    }
  }

  void escanearMarquilla(String codigo) {
    try {
      _estadoEscaneo = 'Escaneando...';
      _errorController.add(_estadoEscaneo);

      Future.delayed(const Duration(seconds: 2), () {
        final material = _buscarMaterialPorCodigo(codigo);

        if (material != null) {
          _materialActualController.add(material);
          _agregarMaterialEscaneado(material);
          _estadoEscaneo = 'Escaneo exitoso';
          _errorController.add(_estadoEscaneo);
        } else {
          _estadoEscaneo = 'Código no encontrado. ¿Desea agregarlo?';
          _errorController.add(_estadoEscaneo);
          _materialActualController.add(null);
        }
      });
    } catch (e) {
      _estadoEscaneo = 'Error al escanear: ${e.toString()}';
      _errorController.add(_estadoEscaneo);
    }
  }

  MaterialRopa? _buscarMaterialPorCodigo(String codigo) {
    try {
      return _materialesBase.firstWhere(
            (material) => material.codigoMarquilla == codigo.toUpperCase(),
      );
    } catch (e) {
      return null;
    }
  }

  void _agregarMaterialEscaneado(MaterialRopa material) {
    if (!_materialesEscaneados.any((m) => m.codigoMarquilla == material.codigoMarquilla)) {
      _materialesEscaneados.add(material);
      _materialesController.add(List.from(_materialesEscaneados));
    }
  }

  List<MaterialRopa> get materialesEscaneados => _materialesEscaneados;

  void limpiarHistorial() {
    _materialesEscaneados.clear();
    _materialesController.add([]);
    _materialActualController.add(null);
    _errorController.add("Historial limpiado");
  }

  void navegarA(int index) {
    _navigationController.add(index);
  }

  void dispose() {
    _materialesController.close();
    _materialActualController.close();
    _errorController.close();
    _navigationController.close();
  }
}