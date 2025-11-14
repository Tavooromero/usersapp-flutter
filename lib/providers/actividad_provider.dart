import 'package:flutter/foundation.dart';
import '../models/actividad.dart';
import '../services/actividad_service.dart';

class ActividadProvider with ChangeNotifier {
  final ActividadService _service = ActividadService();
  List<Actividad> _actividades = [];
  bool _isLoading = false;

  List<Actividad> get actividades => _actividades;
  bool get isLoading => _isLoading;

  Future<void> loadActividades() async {
    _isLoading = true;
    notifyListeners();

    try {
      _actividades = await _service.getActividades();
    } catch (e) {
      print('Error loading actividades: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addActividad(Actividad actividad) async {
    try {
      final nuevaActividad = await _service.createActividad(actividad);
      _actividades.insert(0, nuevaActividad);
      notifyListeners();
    } catch (e) {
      print('Error adding actividad: $e');
      rethrow;
    }
  }

  Future<void> updateActividad(Actividad actividad) async {
    try {
      final actividadActualizada = await _service.updateActividad(actividad);
      final index = _actividades.indexWhere((a) => a.id == actividad.id);
      if (index != -1) {
        _actividades[index] = actividadActualizada;
        notifyListeners();
      }
    } catch (e) {
      print('Error updating actividad: $e');
      rethrow;
    }
  }

  Future<void> deleteActividad(String id) async {
    try {
      await _service.deleteActividad(id);
      _actividades.removeWhere((a) => a.id == id);
      notifyListeners();
    } catch (e) {
      print('Error deleting actividad: $e');
      rethrow;
    }
  }
}