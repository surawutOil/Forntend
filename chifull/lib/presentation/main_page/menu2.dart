import 'package:flutter/material.dart';

class Menu2 extends StatefulWidget {
  const Menu2({super.key});

  @override
  State<Menu2> createState() => _Menu2State();
}

class _Menu2State extends State<Menu2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor
      backgroundColor: const Color.fromARGB(255, 243, 244, 245),
      //AppBar
      appBar: AppBar(
        title: Text("ทดสอบปุ่มกลับ"),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },

          icon: Icon(Icons.arrow_back_ios_rounded),
        ),
        

      ),
     floatingActionButton: FloatingActionButton(
          backgroundColor: const Color.fromRGBO(82, 170, 94, 1.0),
          tooltip: 'Increment',
          onPressed: (){},
          child: const Icon(Icons.add, color: Colors.white, size: 28),
          ),

      // body
      body: Container(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // Colum 1
              Text(
                "ข้อมูลผู้ใช้ทั่วไป",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              
              // colum 2 
               SizedBox(height: 30,),
                SizedBox(height: 30,),
              Container(
                color: Colors.grey,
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
                          Text("name", style: TextStyle(fontSize: 20)),
                          // email
                          Text("email", style: TextStyle(fontSize: 20)),
                        ],
                        
                      ),
                      // icon
                     Spacer(),
                      // SizedBox(width: 30,),
                      CircleAvatar(backgroundColor: Colors.blue,),
                    ],
                  ),
                
                ),
              ),
              // colum 3
              SizedBox(height: 30,),
              Container(
                color: Colors.grey,
                width: double.infinity,
                height: 300,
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
                          Text("Address", style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold)),
                          // email
                           SizedBox(height: 30,),
                          Text("geo", style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold)),
                           SizedBox(height: 30,),
                          Text("other", style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold)),
                           SizedBox(height: 30,),
                          Text("company", style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold)),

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
  }
}
