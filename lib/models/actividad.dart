class Actividad {
  final String? id;
  final String titulo;
  final String descripcion;
  final String fecha;
  final String hora;
  final String lugar;
  final String estado;
  final String prioridad;

  Actividad({
    this.id,
    required this.titulo,
    required this.descripcion,
    required this.fecha,
    required this.hora,
    required this.lugar,
    this.estado = 'pendiente',
    this.prioridad = 'media',
  });

  factory Actividad.fromJson(Map<String, dynamic> json) {
    return Actividad(
      id: json['_id'] ?? json['id'],
      titulo: json['titulo'],
      descripcion: json['descripcion'],
      fecha: json['fecha'],
      hora: json['hora'],
      lugar: json['lugar'],
      estado: json['estado'] ?? 'pendiente',
      prioridad: json['prioridad'] ?? 'media',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'titulo': titulo,
      'descripcion': descripcion,
      'fecha': fecha,
      'hora': hora,
      'lugar': lugar,
      'estado': estado,
      'prioridad': prioridad,
    };
  }

  Actividad copyWith({
    String? id,
    String? titulo,
    String? descripcion,
    String? fecha,
    String? hora,
    String? lugar,
    String? estado,
    String? prioridad,
  }) {
    return Actividad(
      id: id ?? this.id,
      titulo: titulo ?? this.titulo,
      descripcion: descripcion ?? this.descripcion,
      fecha: fecha ?? this.fecha,
      hora: hora ?? this.hora,
      lugar: lugar ?? this.lugar,
      estado: estado ?? this.estado,
      prioridad: prioridad ?? this.prioridad,
    );
  }
}