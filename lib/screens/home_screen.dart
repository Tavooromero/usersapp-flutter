import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/actividad_provider.dart';
import '../models/actividad.dart';
import '../widgets/actividad_card.dart';
import 'add_edit_actividad_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ActividadProvider>(context, listen: false).loadActividades();
    });
  }

  Color _getPriorityColor(String prioridad) {
    switch (prioridad) {
      case 'alta':
        return Colors.red;
      case 'media':
        return Colors.orange;
      case 'baja':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  Color _getEstadoColor(String estado) {
    switch (estado) {
      case 'completada':
        return Colors.green;
      case 'en-progreso':
        return Colors.blue;
      case 'pendiente':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Gestor de Actividades'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: () {
              Provider.of<ActividadProvider>(context, listen: false)
                  .loadActividades();
            },
          ),
        ],
      ),
      body: Consumer<ActividadProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return Center(child: CircularProgressIndicator());
          }

          if (provider.actividades.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.event_note, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'No hay actividades',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  Text(
                    'Presiona el botón + para agregar una',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            itemCount: provider.actividades.length,
            itemBuilder: (context, index) {
              final actividad = provider.actividades[index];
              return ActividadCard(
                actividad: actividad,
                onTap: () {
                  _showActividadDetails(context, actividad);
                },
                onEdit: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AddEditActividadScreen(
                        actividad: actividad,
                      ),
                    ),
                  );
                },
                onDelete: () {
                  _showDeleteDialog(context, actividad);
                },
                priorityColor: _getPriorityColor(actividad.prioridad),
                statusColor: _getEstadoColor(actividad.estado),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddEditActividadScreen(),
            ),
          );
        },
        child: Icon(Icons.add),
        backgroundColor: Colors.blue,
      ),
    );
  }

  void _showActividadDetails(BuildContext context, Actividad actividad) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(actividad.titulo),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Descripción: ${actividad.descripcion}'),
              SizedBox(height: 8),
              Text('Fecha: ${actividad.fecha}'),
              SizedBox(height: 8),
              Text('Hora: ${actividad.hora}'),
              SizedBox(height: 8),
              Text('Lugar: ${actividad.lugar}'),
              SizedBox(height: 8),
              Row(
                children: [
                  Text('Prioridad: '),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getPriorityColor(actividad.prioridad),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      actividad.prioridad.toUpperCase(),
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Row(
                children: [
                  Text('Estado: '),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getEstadoColor(actividad.estado),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      actividad.estado.toUpperCase(),
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, Actividad actividad) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Eliminar Actividad'),
        content: Text('¿Estás seguro de que quieres eliminar "${actividad.titulo}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Provider.of<ActividadProvider>(context, listen: false)
                  .deleteActividad(actividad.id!);
            },
            child: Text(
              'Eliminar',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}