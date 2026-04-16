import 'dart:convert';
import 'package:chifull/presentation/api_list_page/notification_page.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';


class MapPage extends StatefulWidget {
  final User user;

  const MapPage({super.key, required this.user});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  bool isSaved = false;

  @override
  void initState() {
    super.initState();
    checkIfSaved();
  }

  Future<void> checkIfSaved() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList('saved_locations') ?? [];

    final found = data.any((item) {
      final decoded = jsonDecode(item);
      return decoded['id'] == widget.user.id;
    });

    setState(() {
      isSaved = found;
    });
  }

  Future<void> toggleSaveLocation() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList('saved_locations') ?? [];

    if (isSaved) {
      // ลบ
      data.removeWhere((item) {
        final decoded = jsonDecode(item);
        return decoded['id'] == widget.user.id;
      });
    } else {
      // เพิ่ม
      final location = {
        'id': widget.user.id,
        'name': widget.user.name,
        'lat': widget.user.address.geo.lat,
        'lng': widget.user.address.geo.lng,
      };
      data.add(jsonEncode(location));
    }

    await prefs.setStringList('saved_locations', data);
    setState(() {
      isSaved = !isSaved;
    });
  }

  @override
  Widget build(BuildContext context) {
    final lat = double.tryParse(widget.user.address.geo.lat) ?? 0.0;
    final lng = double.tryParse(widget.user.address.geo.lng) ?? 0.0;
    final LatLng position = LatLng(lat, lng);

    return Scaffold(
      appBar: AppBar(
        title: const Text('ตำแหน่งผู้ใช้'),
        backgroundColor: Colors.lightBlue,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 4,
            child: GoogleMap(
              initialCameraPosition: CameraPosition(target: position, zoom: 14),
              markers: {
                Marker(
                  markerId: MarkerId(widget.user.id.toString()),
                  position: position,
                  infoWindow: InfoWindow(
                    title: widget.user.name,
                    snippet: widget.user.address.city,
                  ),
                ),
              },
            ),
          ),
          Expanded(
            flex: 1,
            child: Column(
              children: [
                Container(
                  child: Text(
                    "geo",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                Text(
                  "lat: ${widget.user.address.geo.lat}",
                  style: TextStyle(fontSize: 15),
                ),
                // สำหรับ longitude
                Text(
                  "lng: ${widget.user.address.geo.lng}",
                  style: TextStyle(fontSize: 15),
                ),
              ],
            ),
          ),

          // Column(
          //   mainAxisAlignment: MainAxisAlignment.start,
          //   crossAxisAlignment: CrossAxisAlignment.start,
          //   children: [
          //     Container(

          //       child: Text("geo",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold))),
          //     Text("lat: ${widget.user.address.geo.lat}",style: TextStyle(fontSize: 15)),
          //     // สำหรับ longitude
          //     Text("lng: ${widget.user.address.geo.lng}",style: TextStyle(fontSize: 15)),
          //   ],
          // ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  icon: const Icon(Icons.bookmark_add),
                  label: const Text('บันทึกตำแหน่ง'),
                  onPressed: isSaved ? null : toggleSaveLocation,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: Colors.grey.shade400,
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  icon: const Icon(Icons.bookmark_remove),
                  label: const Text('ลบออกจากที่บันทึก'),
                  onPressed: isSaved ? toggleSaveLocation : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: Colors.grey.shade400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
