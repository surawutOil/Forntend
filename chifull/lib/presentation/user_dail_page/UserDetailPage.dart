import 'package:chifull/presentation/api_list_page/notification_page.dart';
import 'package:chifull/presentation/map_page/map_page.dart';
import 'package:flutter/material.dart';


class UserDetailPage extends StatelessWidget {
  final User user;

  const UserDetailPage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final address = user.address;
    final geo = address.geo;
    return Scaffold(
      // backgroundColor
      backgroundColor: const Color.fromARGB(255, 243, 244, 245),
      //AppBar
      appBar: AppBar(
        backgroundColor: Color(0xFF8ed9ff),
        title: Text("กลับ"),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },

          icon: Icon(Icons.arrow_back_ios_rounded),
        ),
      ),
      // body
      body: Container(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Colum 1
              Text(
                "ข้อมูลผู้ใช้ทั่วไป",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              // colum 2
               SizedBox(height: 30),
               SizedBox(height: 30),
              Container(
                color: Colors.grey[300],
                width: double.infinity,
                height: 100,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      // name email
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // name
                          Text(
                            "${user.name}",
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text("${user.email}"),
                        ],
                      ),
                      // icon
                      Spacer(),
                      // SizedBox(width: 30,),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MapPage(user: user),
                            ),
                          );
                        },
                        child: CircleAvatar(
                        backgroundColor: Color(0xFF8ed9ff),
                          child: Icon(Icons.map, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // colum 3
              SizedBox(height: 30),
              Container(
                color: Colors.grey[300],
                width: double.infinity,
                height: 450,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      // name email
                      Column(
                        // mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        //
                        children: [
                          // name
                          Text("Address :"),
                          Text(' street : "${address.street}"'),
                          Text(' suite : "${address.suite}"'),
                          Text(' city : "${address.city}"'),
                          Text(' zipcode : "${address.zipcode}"'),
                          const SizedBox(height: 10),
                          Text("Geo :"),
                          Text(' lat: "${geo.lat}"'),
                          Text(' lng: "${geo.lng}"'),
                          const SizedBox(height: 10),
                          Text("Other :"),
                          Text(' phone : "${user.phone}"'),
                          Text(' website : "${user.website}"'),
                          const SizedBox(height: 10),
                          Text("Company :"),
                          Text(' name : "${user.company.name}"'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    // return Scaffold(
    //   appBar: AppBar(title: const Text('กลับ'), backgroundColor: Colors.lightBlue),
    //   body: SingleChildScrollView(
    //     padding: const EdgeInsets.all(16),
    //     child: Column(
    //       crossAxisAlignment: CrossAxisAlignment.start,
    //       children: [
    //         const Text("ข้อมูลผู้ใช้ ทั่วไป", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    //         const SizedBox(height: 8),
    //         Card(
    //           elevation: 2,
    //           child: Padding(
    //             padding: const EdgeInsets.all(12),
    //             child: Column(
    //               crossAxisAlignment: CrossAxisAlignment.start,
    //               children: [
    //                 Text("${user.name}", style: const TextStyle(fontWeight: FontWeight.bold)),
    //                 Text("${user.email}"),
    //                 const SizedBox(height: 10),
    //                 Text("Address :"),
    //                 Text(' street : "${address.street}"'),
    //                 Text(' suite : "${address.suite}"'),
    //                 Text(' city : "${address.city}"'),
    //                 Text(' zipcode : "${address.zipcode}"'),
    //                 const SizedBox(height: 10),
    //                 Text("Geo :"),
    //                 Text(' lat: "${geo.lat}"'),
    //                 Text(' lng: "${geo.lng}"'),
    //                 const SizedBox(height: 10),
    //                 Text("Other :"),
    //                 Text(' phone : "${user.phone}"'),
    //                 Text(' website : "${user.website}"'),
    //                 const SizedBox(height: 10),
    //                 Text("Company :"),
    //                 Text(' name : "${user.company.name}"'),
    //                 const SizedBox(height: 16),
    //                 Center(
    //                   child: ElevatedButton.icon(
    //                     icon: const Icon(Icons.map),
    //                     label: const Text("ดูบนแผนที่"),
    //                     onPressed: () {
    //                       Navigator.push(
    //                         context,
    //                         MaterialPageRoute(
    //                           builder: (context) => MapPage(user: user),
    //                         ),
    //                       );
    //                     },
    //                   ),
    //                 ),
    //               ],
    //             ),
    //           ),
    //         ),
    //       ],
    //     ),
    //   ),
    // );
  }
}
