import 'package:chifull/presentation/SavedLocation_Page/SavedLocationPage.dart';
import 'package:chifull/presentation/api_list_page/notification_page.dart';
import 'package:chifull/presentation/calender_page/calendar_page.dart';
import 'package:chifull/presentation/login_page/login_page.dart';
import 'package:chifull/presentation/main_page/home.dart';
import 'package:chifull/presentation/main_page/menu2.dart';
import 'package:chifull/presentation/porfile_page/profile.dart';
import 'package:flutter/material.dart';


class HomePage extends StatefulWidget {
  final String username;

  const HomePage({super.key, required this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  List<Widget> _pages(String username) => [
    // DashboardPage(username: username),
    Home(),
    Notficationpage(),
    CalendarPage(),
    ProfilePageTest(username: username),
  ];

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Color(0xFF8ED9FF),
      elevation: 4,

      shadowColor: Colors.indigo.shade200,
      automaticallyImplyLeading: false,
      title: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "สวัสดี",
                  style: TextStyle(color: Colors.white70, fontSize: 18),
                ),
                Text(
                  widget.username,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const CircleAvatar(
              radius: 25,
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 30, color: Color(0xFF8ED9FF)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      // appBar: _buildAppBar(),
      body: _pages(widget.username)[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        currentIndex: _selectedIndex,
        selectedItemColor: Color(0xFF8ED9FF),
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'หน้าแรก'),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today_outlined),
            label: 'แจ้งเตือน',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.comment_outlined),
            label: 'แสดงความคิดเห็น',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle_outlined),
            label: 'โปรไฟล์',
          ),
        ],
      ),
    );
  }
}

class DashboardPage extends StatelessWidget {
  final String username;
  const DashboardPage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    final List<Widget> items = [
      _buildMenuCard(
        'บันทึกข้อมูลแผนที่',
        Icons.map,
        const Color.fromARGB(255, 182, 181, 182),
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
        const Color.fromARGB(255, 182, 181, 182),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const Menu2()),
          );
        },
      ),
      _buildMenuCard(
        'เมนูที่ 3',
        Icons.message,
        const Color.fromARGB(255, 182, 181, 182),
      ),
      _buildLogoutCard(context),
    ];

    return SingleChildScrollView(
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
          borderRadius: BorderRadius.circular(16),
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
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 182, 181, 182),
          borderRadius: BorderRadius.circular(16),
        ),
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
