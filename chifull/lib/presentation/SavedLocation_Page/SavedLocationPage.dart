import 'dart:convert';
import 'package:chifull/presentation/api_list_page/notification_page.dart';
import 'package:chifull/presentation/map_page/map_page.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';



class SavedLocationPage extends StatefulWidget {
  const SavedLocationPage({super.key});

  @override
  State<SavedLocationPage> createState() => _SavedLocationPageState();
}

class _SavedLocationPageState extends State<SavedLocationPage> {
  List<Map<String, dynamic>> savedLocations = [];

  @override
  void initState() {
    super.initState();
    loadLocations();
  }

  Future<void> loadLocations() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList('saved_locations') ?? [];
    setState(() {
      savedLocations = data.map((e) => jsonDecode(e) as Map<String, dynamic>).toList();
    });
  }

  Future<void> deleteLocation(int index) async {
    final prefs = await SharedPreferences.getInstance();
    savedLocations.removeAt(index);
    final updated = savedLocations.map((e) => jsonEncode(e)).toList();
    await prefs.setStringList('saved_locations', updated);
    loadLocations(); // Refresh
  }

  void goToMap(Map<String, dynamic> data) {
    final user = User(
  id: data['id'],
  name: data['name'],
  username: '',
  phone: '',
  website: '',
  company: Company(name: '', catchPhrase: '', bs: ''),
  address: Address(
    street: '',
    suite: '',
    city: '',
    zipcode: '',
    geo: Geo(
      lat: data['lat'],
      lng: data['lng'],
    ),
  ), email: '',
);


    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => MapPage(user: user)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ตำแหน่งที่บันทึกไว้'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: loadLocations,
          ),
        ],
      ),
      body: savedLocations.isEmpty
          ? const Center(child: Text('ยังไม่มีตำแหน่งที่บันทึกไว้'))
          : ListView.builder(
              itemCount: savedLocations.length,
              itemBuilder: (context, index) {
                final item = savedLocations[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    title: Text(item['name']),
                    subtitle: Text("Lat: ${item['lat']}, Lng: ${item['lng']}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.map),
                          onPressed: () => goToMap(item),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => deleteLocation(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
