import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class LiveShuttleMapScreen extends StatefulWidget {
  const LiveShuttleMapScreen({super.key});

  @override
  State<LiveShuttleMapScreen> createState() => _LiveShuttleMapScreenState();
}

class _LiveShuttleMapScreenState extends State<LiveShuttleMapScreen> {
  late Future<Map<String, dynamic>> _activeShuttleFuture;

  @override
  void initState() {
    super.initState();
    _activeShuttleFuture = _fetchActiveShuttle();
  }

  Future<Map<String, dynamic>> _fetchActiveShuttle() async {
    try {
      final response = await http.get(Uri.parse('http://localhost:3000/api/shuttles/live'));
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load active shuttle');
      }
    } catch (e) {
      throw Exception('Failed to connect to backend: $e');
    }
  }

  void _refresh() {
    setState(() {
      _activeShuttleFuture = _fetchActiveShuttle();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Shuttle Map'),
        backgroundColor: Colors.white,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {},
          ),
        ],
      ),
      body: Stack(
        children: [
          // Placeholder for the map
          Container(
            color: const Color(0xFFE8E8EA),
            child: const Center(
              child: Text('Map Placeholder (Google Maps / Mapbox)'),
            ),
          ),
          
          // Floating overlay panel
          Positioned(
            top: 16,
            left: 16,
            right: 16,
            child: FutureBuilder<Map<String, dynamic>>(
              future: _activeShuttleFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Theme.of(context).colorScheme.primaryContainer.withOpacity(0.1),
                          blurRadius: 10,
                          spreadRadius: 2,
                        )
                      ],
                    ),
                    child: Text('Error: ${snapshot.error}', style: TextStyle(color: Theme.of(context).colorScheme.error)),
                  );
                } else if (!snapshot.hasData) {
                  return const SizedBox.shrink();
                }

                final shuttle = snapshot.data!;
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Theme.of(context).colorScheme.primaryContainer.withOpacity(0.1),
                        blurRadius: 10,
                        spreadRadius: 2,
                      )
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.secondaryContainer,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Shuttle #${shuttle['id']} ${shuttle['status']}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const Spacer(),
                      Text(
                        shuttle['eta'],
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // Map controls
          Positioned(
            bottom: 32,
            right: 16,
            child: Column(
              children: [
                FloatingActionButton(
                  heroTag: 'my_location',
                  mini: true,
                  backgroundColor: Colors.white,
                  foregroundColor: Theme.of(context).colorScheme.primaryContainer,
                  onPressed: () {},
                  child: const Icon(Icons.my_location),
                ),
                const SizedBox(height: 8),
                FloatingActionButton(
                  heroTag: 'refresh',
                  mini: true,
                  backgroundColor: Colors.white,
                  foregroundColor: Theme.of(context).colorScheme.primaryContainer,
                  onPressed: _refresh,
                  child: const Icon(Icons.refresh),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
