import 'package:flutter/material.dart';

class BookYourRideScreen extends StatelessWidget {
  const BookYourRideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Your Ride'),
        backgroundColor: Colors.white,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Pick up location
            TextField(
              decoration: InputDecoration(
                hintText: 'Current Location',
                prefixIcon: Icon(Icons.my_location, color: Theme.of(context).colorScheme.secondaryContainer),
              ),
            ),
            const SizedBox(height: 16),
            
            // Drop off location
            TextField(
              decoration: InputDecoration(
                hintText: 'Where to?',
                prefixIcon: Icon(Icons.location_on, color: Theme.of(context).colorScheme.primaryContainer),
              ),
            ),
            const SizedBox(height: 24),
            
            Text(
              'Recent Destinations',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 20),
            ),
            const SizedBox(height: 16),
            
            // Recent places
            _buildRecentPlace(context, 'Engineering Building', '1.2 miles away', Icons.school),
            const Divider(),
            _buildRecentPlace(context, 'Main Library', '0.8 miles away', Icons.local_library),
            const Divider(),
            _buildRecentPlace(context, 'Student Union', '0.4 miles away', Icons.coffee),
            
            const SizedBox(height: 32),
            
            ElevatedButton(
              onPressed: () {},
              child: const Text('Request Shuttle'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentPlace(BuildContext context, String name, String distance, IconData icon) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainer,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: Theme.of(context).colorScheme.primaryContainer),
      ),
      title: Text(name, style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
      subtitle: Text(distance, style: Theme.of(context).textTheme.bodyMedium),
      trailing: Icon(Icons.chevron_right, color: Theme.of(context).colorScheme.outline),
      contentPadding: EdgeInsets.zero,
      onTap: () {},
    );
  }
}
