import 'package:code/screens/chats_screen.dart';
import 'package:flutter/material.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex=0;
  List<Widget> screens=[ChatsScreen(),ChatsScreen(),ChatsScreen(),ChatsScreen()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      appBar: AppBar(
        title: Text("WhatsApp",
          style: TextStyle(color: Colors.green,fontWeight: FontWeight.bold,fontSize: 29),),
          actions:[ Icon(Icons.camera_alt_rounded),Icon(Icons.more_vert)]



      ),
        body:Center(child: screens[_selectedIndex],),


        bottomNavigationBar: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          selectedItemColor:Colors.green,
          selectedLabelStyle: TextStyle(fontWeight:FontWeight.bold),
          onTap: (index){
            setState(() {
              _selectedIndex=index;
            });
          },
          items: [

            BottomNavigationBarItem(
              icon: Icon(Icons.chat),
              label: "Chats",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.update),
              label: "Updates",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.groups_outlined),
              label: "Communities",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.call_sharp),
              label: "Calls",
            )

          ],
        ),

    );
  }
}
