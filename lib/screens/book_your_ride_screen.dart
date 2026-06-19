import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class BookYourRideScreen extends StatefulWidget {
  const BookYourRideScreen({super.key});

  @override
  State<BookYourRideScreen> createState() => _BookYourRideScreenState();
}

class _BookYourRideScreenState extends State<BookYourRideScreen> {
  final TextEditingController _pickupController = TextEditingController();
  final TextEditingController _destinationController = TextEditingController();
  
  late Future<List<dynamic>> _recentDestinationsFuture;
  bool _isBooking = false;

  @override
  void initState() {
    super.initState();
    _recentDestinationsFuture = _fetchRecentDestinations();
  }

  Future<List<dynamic>> _fetchRecentDestinations() async {
    try {
      final response = await http.get(Uri.parse('http://localhost:3000/api/recent-destinations'));
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load recent destinations');
      }
    } catch (e) {
      throw Exception('Failed to connect to backend: $e');
    }
  }

  Future<void> _bookShuttle() async {
    if (_pickupController.text.isEmpty || _destinationController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter pickup and destination')),
      );
      return;
    }

    setState(() {
      _isBooking = true;
    });

    try {
      final response = await http.post(
        Uri.parse('http://localhost:3000/api/book'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'pickup': _pickupController.text,
          'destination': _destinationController.text,
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('${data['message']}. ETA: ${data['eta']}')),
          );
          _pickupController.clear();
          _destinationController.clear();
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Failed to request shuttle')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isBooking = false;
        });
      }
    }
  }

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'school':
        return Icons.school;
      case 'local_library':
        return Icons.local_library;
      case 'coffee':
        return Icons.coffee;
      default:
        return Icons.place;
    }
  }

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
              controller: _pickupController,
              decoration: InputDecoration(
                hintText: 'Current Location',
                prefixIcon: Icon(Icons.my_location, color: Theme.of(context).colorScheme.secondaryContainer),
              ),
            ),
            const SizedBox(height: 16),
            
            // Drop off location
            TextField(
              controller: _destinationController,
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
            
            // Recent places from API
            FutureBuilder<List<dynamic>>(
              future: _recentDestinationsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('No recent destinations'));
                }

                return Column(
                  children: snapshot.data!.map((place) {
                    return Column(
                      children: [
                        _buildRecentPlace(
                          context, 
                          place['name'], 
                          place['distance'], 
                          _getIconData(place['iconName'])
                        ),
                        const Divider(),
                      ],
                    );
                  }).toList(),
                );
              },
            ),
            
            const SizedBox(height: 32),
            
            ElevatedButton(
              onPressed: _isBooking ? null : _bookShuttle,
              child: _isBooking 
                ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                : const Text('Request Shuttle'),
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
      onTap: () {
        _destinationController.text = name;
      },
    );
  }
}
