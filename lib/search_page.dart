
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:latlong2/latlong.dart';
import 'map_page.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final searchController = TextEditingController();

  void _searchPlace(String place) async {
    if (place.isEmpty) return;

    try {
      List<Location> locations = await locationFromAddress(place);
      if (locations.isNotEmpty) {
        LatLng newCenter = LatLng(
          locations.first.latitude,
          locations.first.longitude,
        );
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => MapPage(center: newCenter),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Location not found')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search a Place')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Search field
            TextField(
              controller: searchController,
              decoration: const InputDecoration(
                hintText: 'Enter a place',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onSubmitted: _searchPlace, // Press Enter
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => _searchPlace(searchController.text),
              child: const Text('Search'),
            ),
          ],
        ),
      ),
    );
  }
}


