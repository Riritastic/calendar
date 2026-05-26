import 'package:flutter/material.dart';
import 'settings_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Upcoming events:',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            
            // Sección: Alta Prioridad
            const SectionHeader(
              title: 'High priority:', 
              icon: Icons.error, 
              color: Colors.orangeAccent,
            ),
            const SizedBox(height: 12),
            const WireframeTaskCard(title: 'Critical Team Sync', date: '21/05/2026', time: '14:00-16:00', isHighPriority: true),
            const WireframeTaskCard(title: 'Review System Architecture', date: '21/05/2026', time: '18:00-20:00', isHighPriority: true),
            const WireframeTaskCard(title: 'Client Demo Milestone', date: '28/05/2026', time: '10:00-12:00', isHighPriority: true),
            
            const SizedBox(height: 24),
            
            // Sección: Más Cercanos
            const SectionHeader(
              title: 'Soonest:', 
              icon: Icons.access_time, 
              color: Colors.blueAccent,
            ),
            const SizedBox(height: 12),
            const WireframeTaskCard(title: 'Quick Catchup', date: '09/05/2026', time: '14:00-16:00'),
            const WireframeTaskCard(title: 'Database Backups Check', date: '09/05/2026', time: '18:00-20:00'),
            const WireframeTaskCard(title: 'UI Tweaks Session', date: '10/05/2026', time: '10:00-12:00'),

            const SizedBox(height: 24),
            
            // Indicador de fecha actual del Wireframe
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: const Text(
                'Current date: 09/05/2026',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold, 
                  color: Colors.grey,
                ),
              ),
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueAccent,
        onPressed: () => _showAddTaskModal(context),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  // Modal para simular la creación de tareas con el toggle de Importante
  void _showAddTaskModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        bool isImportant = true; 
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Add New Task',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              const TextField(
                decoration: InputDecoration(
                  labelText: 'Task Title',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.orangeAccent.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.star, color: Colors.orangeAccent),
                        SizedBox(width: 8),
                        Text(
                          'Mark as Important',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.orangeAccent,
                          ),
                        ),
                      ],
                    ),
                    Switch(
                      value: isImportant,
                      activeColor: Colors.orangeAccent,
                      onChanged: (val) {},
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Save Task', style: TextStyle(color: Colors.white)),
                ),
              )
            ],
          ),
        );
      },
    );
  }
}

/// --- COMPONENTES AUXILIARES ---

class SectionHeader extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;

  const SectionHeader({
    super.key, 
    required this.title, 
    required this.icon, 
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 18, 
            fontWeight: FontWeight.bold, 
            color: color,
          ),
        ),
      ],
    );
  }
}

class WireframeTaskCard extends StatelessWidget {
  final String title;
  final String date;
  final String time;
  final bool isHighPriority;

  const WireframeTaskCard({
    super.key,
    required this.title,
    required this.date,
    required this.time,
    this.isHighPriority = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: isHighPriority 
            ? Border.all(color: Colors.orangeAccent.withOpacity(0.4), width: 1.5) 
            : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isHighPriority 
                  ? Colors.orangeAccent.withOpacity(0.1) 
                  : Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              isHighPriority ? Icons.star : Icons.calendar_today, 
              color: isHighPriority ? Colors.orangeAccent : Colors.blueAccent,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16, 
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 5),
                Text(
                  '$date  •  $time',
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.more_vert)
        ],
      ),
    );
  }
}