import 'package:flutter/material.dart';
import 'package:mannai_user_app/views/screens/ServiceRequest.dart';
import 'package:mannai_user_app/views/screens/dashborad.dart';
import 'package:mannai_user_app/views/screens/my_service_request.dart';
import 'package:mannai_user_app/views/screens/myprofile.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  int _selectedIndex = 0;

  final List<Widget> screens = [
    Center(child: Dashboard()),
    MyServiceRequest(),
    Center(child: Text("Profile")),
    Myprofile(),
    Center(child: Text("Settings")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[_selectedIndex],

      bottomNavigationBar: Container(
        height: 85,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, -2),
            ),
          ],
        ),

        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
          child: BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            backgroundColor: Colors.white,
            elevation: 0,
            type: BottomNavigationBarType.fixed,

            selectedItemColor: Color(0xFF0F7757),
            unselectedItemColor: Colors.grey,

            selectedLabelStyle: const TextStyle(fontSize: 12),
            unselectedLabelStyle: const TextStyle(fontSize: 12),

            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: ImageIcon(
                  AssetImage("assets/icons/home.png"),
                  size: 26,
                ),
                label: "Home",
              ),
              BottomNavigationBarItem(
                icon: ImageIcon(
                  AssetImage("assets/icons/services.png"),
                  size: 28,
                ),
                activeIcon: Icon(Icons.list_alt),
                label: "Service",
              ),
              BottomNavigationBarItem(
                icon: ImageIcon(AssetImage("assets/icons/chat.png"), size: 26),
                activeIcon: Icon(Icons.list_alt),
                label: "Live Chat",
              ),
              BottomNavigationBarItem(
                icon: ImageIcon(
                  AssetImage("assets/icons/profile.png"),
                  size: 26,
                ),
                activeIcon: Icon(Icons.person),
                label: "Profile",
              ),
              BottomNavigationBarItem(
                icon: ImageIcon(
                  AssetImage("assets/icons/setting.png"),
                  size: 26,
                ),
                activeIcon: Icon(Icons.settings),
                label: "Settings",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
