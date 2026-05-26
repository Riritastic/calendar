import 'package:flutter/material.dart';
import 'settings_page.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
        leading: const Icon(Icons.menu),
        title: const Text(
          'Agenda x',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsPage()),
              );
            },
          )
        ],
      ),
      body: Column(
        children: [
          // 1. Selector de Fecha Superior (con flechas)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_left, size: 32),
                  onPressed: () {},
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.black),
                  ),
                  child: const Text(
                    'Current date:\n09/05/2026',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      height: 1.2,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.arrow_right, size: 32),
                  onPressed: () {},
                ),
              ],
            ),
          ),

          // 2. Panel Principal de Tareas Diarias
          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.7),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: ListView(
                children: const [
                  InteractiveTaskRow(title: 'Diseño de Interfaces', time: '13:00-14:00', initialChecked: true),
                  InteractiveTaskRow(title: 'Almuerzo de Equipo', time: '14:00-16:00', initialChecked: false),
                  InteractiveTaskRow(title: 'Revisión de Repositorio', time: '16:00-17:00', initialChecked: false),
                  InteractiveTaskRow(title: 'Pruebas Unitarias', time: '17:00-18:00', initialChecked: true),
                  InteractiveTaskRow(title: 'Despliegue de Servidor', time: '20:00-21:00', initialChecked: true),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // 3. Panel Inferior - Recordatorio de Tareas Importantes
          Container(
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                PlaceholderImportantRow(text: 'Placeholder important task (21/05/2026, 14:00-16:00)'),
                const SizedBox(height: 8),
                PlaceholderImportantRow(text: 'Placeholder important task 2 (21/05/2026, 18:00-20:00)'),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueAccent,
        onPressed: () {},
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

/// --- WIDGETS DE COMPONENTES AUXILIARES ---

/// Fila de Tarea Interactiva con Checkbox y Botón de Eliminar
class InteractiveTaskRow extends StatefulWidget {
  final String title;
  final String time;
  final bool initialChecked;

  const InteractiveTaskRow({
    super.key,
    required this.title,
    required this.time,
    required this.initialChecked,
  });

  @override
  State<InteractiveTaskRow> createState() => _InteractiveTaskRowState();
}

class _InteractiveTaskRowState extends State<InteractiveTaskRow> {
  late bool _isChecked;

  @override
  void initState() {
    super.initState();
    _isChecked = widget.initialChecked;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 6,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Row(
        children: [
          // Punto de viñeta del Wireframe
          const Icon(Icons.circle, size: 8, color: Colors.black87),
          const SizedBox(width: 12),
          
          // Título de la tarea
          Expanded(
            child: Text(
              widget.title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                decoration: _isChecked ? TextDecoration.lineThrough : null,
                color: _isChecked ? Colors.grey : Colors.black87,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
                ),
              ),
          
          // Indicador de Hora
          Text(
            widget.time,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.black54,
            ),
          ),
          const SizedBox(width: 8),
          
          // Checkbox Interactivo
          Checkbox(
            value: _isChecked,
            activeColor: Colors.blueAccent,
            onChanged: (bool? value) {
              setState(() {
                _isChecked = value ?? false;
              });
            },
          ),
          
          // Icono de eliminar
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.black54, size: 22),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

/// Fila con viñeta para el listado de tareas importantes inferiores
class PlaceholderImportantRow extends StatelessWidget {
  final String text;

  const PlaceholderImportantRow({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 6.0),
          child: Icon(Icons.circle, size: 5, color: Colors.black87),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}