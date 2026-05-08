import 'package:flutter/material.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  int _selectedDay = 8; 

  final Map<int, List<Map<String, dynamic>>> _monthlyEvents = {
    8: [
      {
        'title': 'Laboratorio de Flutter', 
        'desc': 'Implementación de ListView y refactorización.', 
        'time': '08:00 AM - 10:00 AM', 
        'room': 'Lab. Cómputo 301', 
        'team': 'Individual', 
        'details': 'Completar la Sección A del laboratorio: construir un calendario móvil interactivo usando Flutter, aplicar un diseño moderno, y preparar el código para subirlo a Git con su respectiva imagen de evidencia.', 
        'icon': Icons.code_rounded, 
        'color': const Color(0xFF00A2D3)
      },
      {
        'title': 'Modelado de Procesos', 
        'desc': 'Avance del proyecto "Gestión de Viajes".', 
        'time': '10:30 AM - 12:30 PM', 
        'room': 'Aula 402 - Pabellón A', 
        'team': 'Con compañero de proyecto', 
        'details': 'Trabajo en Bizagi Modeler. Enfocarnos en el Pool 2 del proceso: configurar correctamente las compuertas, el sub-proceso de control de embarque y la gestión de incidencias.', 
        'icon': Icons.account_tree_rounded, 
        'color': const Color(0xFFE53935)
      },
    ],
    15: [
      {
        'title': 'Exposición de Inglés', 
        'desc': 'Presentación oral evaluativa.', 
        'time': '09:00 AM - 09:45 AM', 
        'room': 'Aula 205', 
        'team': 'Individual', 
        'details': 'Presentación de 3 minutos sobre el plato tradicional "Causa". Explicar ingredientes locales, origen histórico y receta tradicional en inglés fluido.', 
        'icon': Icons.record_voice_over_rounded, 
        'color': const Color(0xFF43A047)
      },
    ],
    22: [
      {
        'title': 'Entrega de Laboratorio B', 
        'desc': 'Revisión final de la Calculadora Flutter.', 
        'time': '14:00 PM - 16:00 PM', 
        'room': 'Lab. Cómputo 301', 
        'team': 'Individual', 
        'details': 'Demostrar el funcionamiento de la calculadora, asegurar código limpio y entregar enlace de Git al docente.', 
        'icon': Icons.calculate_rounded, 
        'color': const Color(0xFFFB8C00)
      },
    ]
  };

  int _getTotalNotifications() {
    int total = 0;
    _monthlyEvents.forEach((key, events) => total += events.length);
    return total;
  }

  void _showEventDetails(BuildContext context, Map<String, dynamic> event) {
    showModalBottomSheet(
      context: context, 
      backgroundColor: Colors.transparent, 
      isScrollControlled: true,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white, 
            borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30))
          ),
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisSize: MainAxisSize.min, 
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 50, 
                  height: 5, 
                  decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))
                )
              ),
              const SizedBox(height: 25),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12), 
                    decoration: BoxDecoration(color: event['color'].withOpacity(0.1), borderRadius: BorderRadius.circular(15)), 
                    child: Icon(event['icon'], color: event['color'], size: 30)
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start, 
                      children: [
                        Text(event['title'], style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF002244))), 
                        const SizedBox(height: 4), 
                        Text(event['time'], style: TextStyle(fontWeight: FontWeight.bold, color: event['color']))
                      ]
                    )
                  ),
                ],
              ),
              const SizedBox(height: 25), 
              const Divider(), 
              const SizedBox(height: 15),
              Row(
                children: [
                  const Icon(Icons.location_on_rounded, color: Colors.grey, size: 20), 
                  const SizedBox(width: 10), 
                  Text(event['room'], style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500))
                ]
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  const Icon(Icons.group_rounded, color: Colors.grey, size: 20), 
                  const SizedBox(width: 10), 
                  Text('Equipo: ${event['team']}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500))
                ]
              ),
              const SizedBox(height: 20),
              const Text('¿Qué haremos?', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF002244))),
              const SizedBox(height: 10),
              Text(event['details'], style: const TextStyle(fontSize: 15, color: Color(0xFF555555), height: 1.5)),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity, 
                height: 50, 
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF003A70), 
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)), 
                    elevation: 0
                  ), 
                  onPressed: () => Navigator.pop(context), 
                  child: const Text('Entendido', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold))
                )
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedEvents = _monthlyEvents[_selectedDay] ?? [];
    final totalPending = _getTotalNotifications();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(top: 60, left: 20, right: 20, bottom: 20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF002244), Color(0xFF004B8D)], begin: Alignment.topLeft, end: Alignment.bottomRight), 
              borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(40), bottomRight: Radius.circular(40)), 
              boxShadow: [BoxShadow(color: const Color(0xFF003A70).withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10))]
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Icon(Icons.grid_view_rounded, color: Colors.white, size: 28),
                    const Text('Calendario Académico', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 18, letterSpacing: 1.0)),
                    Stack(
                      clipBehavior: Clip.none, 
                      children: [
                        const Icon(Icons.notifications_none_rounded, color: Colors.white, size: 28),
                        if (totalPending > 0) 
                          Positioned(
                            right: -2, top: -2, 
                            child: Container(
                              padding: const EdgeInsets.all(4), 
                              decoration: const BoxDecoration(color: Colors.redAccent, shape: BoxShape.circle), 
                              child: Text(totalPending.toString(), style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))
                            )
                          )
                      ]
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 18), onPressed: () {}),
                    const Text('Mayo 2026', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                    IconButton(icon: const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white, size: 18), onPressed: () {}),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.0), 
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround, 
              children: [
                _DayText('Lu'), _DayText('Ma'), _DayText('Mi'), _DayText('Ju'), 
                _DayText('Vi'), _DayText('Sá'), _DayText('Do', isWeekend: true)
              ]
            )
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: GridView.builder(
              padding: EdgeInsets.zero, 
              shrinkWrap: true, 
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7, childAspectRatio: 1.1, crossAxisSpacing: 8, mainAxisSpacing: 10
              ),
              itemCount: 31,
              itemBuilder: (context, index) {
                int day = index + 1; 
                bool isSelected = day == _selectedDay; 
                bool hasEvents = _monthlyEvents.containsKey(day);
                return GestureDetector(
                  onTap: () => setState(() => _selectedDay = day),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: isSelected ? const LinearGradient(colors: [Color(0xFF00A2D3), Color(0xFF0075A2)], begin: Alignment.topLeft, end: Alignment.bottomRight) : null, 
                      color: isSelected ? null : Colors.white, 
                      borderRadius: BorderRadius.circular(14), 
                      boxShadow: isSelected ? [BoxShadow(color: const Color(0xFF00A2D3).withOpacity(0.4), blurRadius: 10, offset: const Offset(0, 4))] : [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 5, offset: const Offset(0, 2))]
                    ),
                    child: Stack(
                      alignment: Alignment.center, 
                      children: [
                        Text(day.toString(), style: TextStyle(color: isSelected ? Colors.white : const Color(0xFF333333), fontWeight: isSelected ? FontWeight.bold : FontWeight.w500, fontSize: 16)),
                        if (hasEvents && !isSelected) 
                          Positioned(
                            bottom: 4, 
                            child: Container(width: 5, height: 5, decoration: const BoxDecoration(color: Color(0xFF00A2D3), shape: BoxShape.circle))
                          ),
                      ]
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: Container(
              width: double.infinity, 
              padding: const EdgeInsets.only(top: 15, left: 20, right: 20),
              decoration: const BoxDecoration(
                color: Colors.white, 
                borderRadius: BorderRadius.only(topLeft: Radius.circular(40), topRight: Radius.circular(40)), 
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -5))]
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10)))
                  ),
                  const SizedBox(height: 15),
                  Text('Eventos del $_selectedDay de Mayo', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF003A70))),
                  const SizedBox(height: 15),
                  Expanded(
                    child: selectedEvents.isEmpty
                        ? const Center(child: Text('Día libre. No hay eventos.', style: TextStyle(color: Colors.grey, fontSize: 16)))
                        : ListView.builder(
                            padding: const EdgeInsets.only(bottom: 80), 
                            itemCount: selectedEvents.length,
                            itemBuilder: (context, index) => GestureDetector(
                              onTap: () => _showEventDetails(context, selectedEvents[index]), 
                              child: _EventCard(event: selectedEvents[index])
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {}, 
        backgroundColor: const Color(0xFF003A70), 
        child: const Icon(Icons.add_rounded, color: Colors.white, size: 30)
      ),
    );
  }
}

class _DayText extends StatelessWidget {
  final String day; 
  final bool isWeekend;
  
  const _DayText(this.day, {this.isWeekend = false});
  
  @override 
  Widget build(BuildContext context) => Text(day, style: TextStyle(color: isWeekend ? const Color(0xFFE53935) : const Color(0xFF757575), fontWeight: FontWeight.w700, fontSize: 14));
}

class _EventCard extends StatelessWidget {
  final Map<String, dynamic> event;
  
  const _EventCard({required this.event});
  
  @override 
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15), 
      padding: const EdgeInsets.all(15), 
      decoration: BoxDecoration(
        color: const Color(0xFFF4F7FC), 
        borderRadius: BorderRadius.circular(20), 
        border: Border.all(color: const Color(0xFFE0E6ED))
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start, 
        children: [
          Container(width: 4, height: 50, decoration: BoxDecoration(color: event['color'], borderRadius: BorderRadius.circular(10))),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start, 
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween, 
                  children: [
                    Expanded(child: Text(event['title']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF002244)))), 
                    Text(event['time']!.split(' - ')[0], style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: event['color']))
                  ]
                ), 
                const SizedBox(height: 5), 
                Text(event['desc']!, style: const TextStyle(color: Color(0xFF555555), fontSize: 13, height: 1.4))
              ]
            )
          ),
        ]
      ),
    );
  }
}