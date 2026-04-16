import 'package:chifull/common/widgets/header_section.dart';
import 'package:chifull/presentation/SavedLocation_Page/SavedLocationPage.dart';
import 'package:chifull/presentation/login_page/login_page.dart';
import 'package:chifull/presentation/main_page/home_page.dart';
import 'package:chifull/presentation/main_page/menu2.dart';

import 'package:chifull/presentation/qr_page/qr.dart';
import 'package:chifull/presentation/qr_page/qr_test.dart';
import 'package:flutter/material.dart';


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    final List<Widget> items = [
      _buildMenuCard(
        'บันทึกข้อมูลแผนที่',
        Icons.map,
        const Color(0xFFd9d9d9),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const SavedLocationPage()),
          );
        },
      ),
      _buildMenuCard(
        'เมนู2',
        Icons.map,
        const Color(0xFFd9d9d9),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => Menu2()),
          );
        },
      ),
      _buildMenuCard(
        'เมนู3',
        Icons.map,
        const Color(0xFFd9d9d9),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const QrTest()),
          );
        },
      ),
      _buildLogoutCard(context),
    ];

    Widget buildHeader(BuildContext context) => Container(
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
      child: Row(
        children: [
          SizedBox(height: 40,),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: CircleAvatar(backgroundColor: Colors.white,),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              "internship",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );

    Widget buildMenuItems(BuildContext context) => Column(
      children: [
        ListTile(
          leading: const Icon(Icons.filter_list_outlined,color: Colors.white ,),
          title: const Text('Home', style: TextStyle(color: Colors.white)),
          onTap: () {
            Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const HomePage(username: "dev",)),
          );
          },
        ),
        ListTile(
          leading: const Icon(Icons.filter_none_rounded,color:Colors.white ),
          title: const Text(
            'scna QR Code',
            style: TextStyle(color: Colors.white),
          ),
          onTap: () {
           Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const Qr()),
          );
          },
        ),
      ],
    );
    final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
    return Scaffold(
      key: _scaffoldKey,
      drawer: Drawer(
        backgroundColor: Color(0xFF8ed9ff),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [buildHeader(context), buildMenuItems(context)],
          ),
        ),
      ),
      body: Column(
        children: [
          HeaderWidget(slidebar: _scaffoldKey),
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: 30,
                crossAxisSpacing: 30,
                children: items,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard(
    String title,
    IconData icon,
    Color color, {
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.8),

          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(2, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 36, color: Colors.white),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(fontSize: 18, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoutCard(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const LoginPage()),
          (route) => false,
        );
      },
      child: Container(
        decoration: BoxDecoration(color: Color(0xFFd9d9d9)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.logout, color: Colors.white, size: 36),
            SizedBox(height: 10),
            Text(
              'ออกจากระบบ',
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
