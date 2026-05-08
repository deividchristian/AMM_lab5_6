import 'package:flutter/material.dart';
import 'screens/calendar_screen.dart';
import 'screens/calculator_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Herramientas Tecsup',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
      ),

      builder: (context, child) {
        return Scaffold(
          backgroundColor: Colors.grey[900],
          body: Center(
            child: Container(
              width: 390,
              height: 844,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(45),
                boxShadow: [
                  BoxShadow(color: const Color(0xFF00A2D3).withOpacity(0.3), blurRadius: 40, spreadRadius: 5)
                ]
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: ClipRRect(borderRadius: BorderRadius.circular(35), child: child),
              ),
            ),
          ),
        );
      },
      home: const MainNavigationScreen(),
    );
  }
}


class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const CalendarScreen(),
    const CalculatorScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index; 
          });
        },
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF00A2D3), 
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month_rounded),
            label: 'Calendario',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate_rounded),
            label: 'Calculadora',
          ),
        ],
      ),
    );
  }
}