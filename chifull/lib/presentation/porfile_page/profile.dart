import 'package:chifull/common/widgets/header_section.dart';
import 'package:chifull/presentation/login_page/login_page.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'package:shared_preferences/shared_preferences.dart';

class ProfilePageTest extends StatefulWidget {
  final String username;
  const ProfilePageTest({super.key, required this.username});

  @override
  State<ProfilePageTest> createState() => _ProfilePageTestState();
}

class _ProfilePageTestState extends State<ProfilePageTest> {
  String appversion = "";
  @override
  void initState() {
    super.initState();
    _loadDeviceVersion();
  }

  Future<void> _loadDeviceVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    setState(() {
      appversion = packageInfo.version;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          HeaderWidget(),
          SizedBox(height: 60),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: OutlinedButton.icon(
              icon: const Icon(Icons.person_outline),
              label: const Text("ตั้งค่าความเป็นส่วนตัว"),
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                side: const BorderSide(color: Colors.grey),
                foregroundColor: Colors.black87,
              ),
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: OutlinedButton.icon(
              icon: const Icon(Icons.edit_outlined),
              label: const Text("เปลี่ยนรหัสผ่าน"),
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                side: const BorderSide(color: Colors.grey),
                foregroundColor: Colors.black87,
              ),
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: OutlinedButton.icon(
              icon: Icon(Icons.logout_outlined),
              label: Text("ออกจากระบบ"),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                side: const BorderSide(color: Colors.grey),
                foregroundColor: Colors.black87,
              ),
              onPressed: () async {
                final prefs = await SharedPreferences.getInstance();
                await prefs.clear(); // หรือลบแค่ isLoggedIn ก็ได้
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                );
              },
            ),
          ),
          Container(
          decoration: BoxDecoration(color: Colors.grey.shade200),
          child: Text(
            "ระบบของคุณ: $appversion",
            style: const TextStyle(fontSize: 14, color: Colors.black54),
          ),
        ),
        ],
      ),
    );
  }
}
