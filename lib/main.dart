import 'package:flutter/material.dart';
import 'theme.dart';
import 'screens/route_schedules_screen.dart';
import 'screens/live_shuttle_map_screen.dart';
import 'screens/book_your_ride_screen.dart';

void main() {
  runApp(const RouteSchedulesApp());
}

class RouteSchedulesApp extends StatelessWidget {
  const RouteSchedulesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Route Schedules',
      theme: AppTheme.lightTheme,
      home: const MainNavigationScreen(),
      debugShowCheckedModeBanner: false,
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
    const RouteSchedulesScreen(),
    const LiveShuttleMapScreen(),
    const BookYourRideScreen(),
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
        selectedItemColor: AppTheme.primaryContainer,
        unselectedItemColor: AppTheme.outline,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.schedule),
            label: 'Schedules',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.map),
            label: 'Live Map',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.directions_bus),
            label: 'Book Ride',
          ),
        ],
      ),
    );
  }
}
