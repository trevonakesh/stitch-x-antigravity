import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class RouteSchedulesScreen extends StatefulWidget {
  const RouteSchedulesScreen({super.key});

  @override
  State<RouteSchedulesScreen> createState() => _RouteSchedulesScreenState();
}

class _RouteSchedulesScreenState extends State<RouteSchedulesScreen> {
  late Future<List<dynamic>> _routesFuture;

  @override
  void initState() {
    super.initState();
    _routesFuture = _fetchRoutes();
  }

  Future<List<dynamic>> _fetchRoutes() async {
    // Note: using localhost for windows/web, 10.0.2.2 for android emulator
    try {
      final response = await http.get(Uri.parse('http://localhost:3000/api/routes'));
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load routes');
      }
    } catch (e) {
      throw Exception('Failed to connect to backend: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Route Schedules'),
        backgroundColor: Colors.white,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        elevation: 0,
      ),
      body: FutureBuilder<List<dynamic>>(
        future: _routesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No upcoming routes'));
          }

          final routes = snapshot.data!;
          return ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              Text(
                'Upcoming Departures',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),
              ...routes.map((route) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: _buildRouteCard(
                    context,
                    routeNumber: route['routeNumber'],
                    routeName: route['routeName'],
                    departureTime: route['departureTime'],
                    status: route['status'],
                    isUrgent: route['isUrgent'],
                  ),
                );
              }).toList(),
            ],
          );
        },
      ),
    );
  }

  Widget _buildRouteCard(BuildContext context, {required String routeNumber, required String routeName, required String departureTime, required String status, required bool isUrgent}) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        routeNumber,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      routeName,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                Icon(Icons.chevron_right, color: Theme.of(context).colorScheme.outline),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(Icons.schedule, size: 20, color: Theme.of(context).colorScheme.outline),
                const SizedBox(width: 8),
                Text(
                  departureTime,
                  style: TextStyle(
                    color: isUrgent ? Theme.of(context).colorScheme.secondaryContainer : Theme.of(context).colorScheme.onSurface,
                    fontWeight: isUrgent ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: status == 'Delayed' ? Theme.of(context).colorScheme.errorContainer : Theme.of(context).colorScheme.surfaceContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      color: status == 'Delayed' ? Theme.of(context).colorScheme.error : Theme.of(context).colorScheme.onSurfaceVariant,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
