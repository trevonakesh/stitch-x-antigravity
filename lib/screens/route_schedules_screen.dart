import 'package:flutter/material.dart';

class RouteSchedulesScreen extends StatelessWidget {
  const RouteSchedulesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Route Schedules'),
        backgroundColor: Colors.white,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Text(
            'Upcoming Departures',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          _buildRouteCard(
            context,
            routeNumber: 'A1',
            routeName: 'Campus Loop North',
            departureTime: 'In 5 mins',
            status: 'On Time',
            isUrgent: true,
          ),
          const SizedBox(height: 16),
          _buildRouteCard(
            context,
            routeNumber: 'B2',
            routeName: 'Research Park Express',
            departureTime: 'In 12 mins',
            status: 'On Time',
            isUrgent: false,
          ),
          const SizedBox(height: 16),
          _buildRouteCard(
            context,
            routeNumber: 'C3',
            routeName: 'Downtown Connector',
            departureTime: 'In 25 mins',
            status: 'Delayed',
            isUrgent: false,
          ),
        ],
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
