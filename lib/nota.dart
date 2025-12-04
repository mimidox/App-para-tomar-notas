class Nota {
  String nombre;
  String descripcion;
  String fechaInicio;
  String fechaFin;
  bool completado;

  Nota({
    required this.nombre,
    required this.descripcion,
    required this.fechaInicio,
    required this.fechaFin,
    this.completado = false,
  });
}
