import 'package:flutter/material.dart';


import 'package:shared_preferences/shared_preferences.dart';

class HeaderWidget extends StatefulWidget {
  const HeaderWidget({super.key, this.slidebar});
  final GlobalKey<ScaffoldState>? slidebar;

  @override
  State<HeaderWidget> createState() => _HeaderWidgetState();
}

class _HeaderWidgetState extends State<HeaderWidget> {
  String? username;

  @override
  void initState() {
    super.initState();
    loadUserData(); // ไม่ใส่ async ตรงนี้
  }

  Future<void> loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      username = prefs.getString('username') ?? 'ไม่พบชื่อ';
    });
  }

  @override
  Widget build(BuildContext context) {
    final slidebarkey = widget.slidebar;
    return Container(
      color: const Color(0xFF8ed9ff),
      height: 180,
      width: double.infinity,
      padding: const EdgeInsets.all(20.0),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (slidebarkey != null)
                  IconButton(
                    icon: Icon(Icons.menu),
                    onPressed: () {
                      slidebarkey.currentState?.openDrawer();
                   
                    },
                  ),
                const Text(
                  "สวัสดี",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  username ?? 'กำลังโหลด...',
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const CircleAvatar(backgroundColor: Colors.white, radius: 40),
        ],
      ),
    );
  }
}
