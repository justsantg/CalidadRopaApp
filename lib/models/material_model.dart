class MaterialRopa {
  final String id;
  final String nombre;
  final String codigoMarquilla;
  final String calidad;
  final String descripcion;
  final String imagenUrl;
  final double porcentajeCalidad;
  final DateTime fechaCreacion;
  final String composicion;
  final String cuidados;
  final String origen;

  MaterialRopa({
    required this.id,
    required this.nombre,
    required this.codigoMarquilla,
    required this.calidad,
    required this.descripcion,
    required this.imagenUrl,
    required this.porcentajeCalidad,
    required this.fechaCreacion,
    required this.composicion,
    required this.cuidados,
    required this.origen,
  });

  factory MaterialRopa.fromJson(Map<String, dynamic> json) {
    return MaterialRopa(
      id: json['id'],
      nombre: json['nombre'],
      codigoMarquilla: json['codigoMarquilla'],
      calidad: json['calidad'],
      descripcion: json['descripcion'],
      imagenUrl: json['imagenUrl'],
      porcentajeCalidad: json['porcentajeCalidad'].toDouble(),
      fechaCreacion: DateTime.parse(json['fechaCreacion']),
      composicion: json['composicion'],
      cuidados: json['cuidados'],
      origen: json['origen'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'codigoMarquilla': codigoMarquilla,
      'calidad': calidad,
      'descripcion': descripcion,
      'imagenUrl': imagenUrl,
      'porcentajeCalidad': porcentajeCalidad,
      'fechaCreacion': fechaCreacion.toIso8601String(),
      'composicion': composicion,
      'cuidados': cuidados,
      'origen': origen,
    };
  }
}