import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/actividad.dart';

class ActividadService {
  // Para Android emulator usa 10.0.2.2
  static const String baseUrl = 'http://10.0.2.2:4001/api/actividades';

  Future<List<Actividad>> getActividades() async {
    try {
      print(' Conectando a: $baseUrl');
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final List<dynamic> actividadesJson = jsonData['data'];
        return actividadesJson.map((json) => Actividad.fromJson(json)).toList();
      } else {
        throw Exception('Error al cargar actividades: ${response.statusCode}');
      }
    } catch (e) {
      print(' Error de conexión: $e');
      throw Exception('Error de conexión: $e');
    }
  }

  Future<Actividad> createActividad(Actividad actividad) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(actividad.toJson()),
      );

      if (response.statusCode == 201) {
        final jsonData = json.decode(response.body);
        return Actividad.fromJson(jsonData['data']);
      } else {
        throw Exception('Error al crear actividad: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  Future<Actividad> updateActividad(Actividad actividad) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/${actividad.id}'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(actividad.toJson()),
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return Actividad.fromJson(jsonData['data']);
      } else {
        throw Exception(
            'Error al actualizar actividad: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  Future<void> deleteActividad(String id) async {
    try {
      final response = await http.delete(Uri.parse('$baseUrl/$id'));

      if (response.statusCode != 200) {
        throw Exception('Error al eliminar actividad: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }
}
