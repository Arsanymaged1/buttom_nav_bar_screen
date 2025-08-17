import 'package:flutter/material.dart';

import 'home.dart';
import 'profile.dart';
import 'search.dart';

class ButtomNavPage extends StatefulWidget {
  const ButtomNavPage({super.key});

  @override
  State<ButtomNavPage> createState() => _ButtomNavPageState();
}

class _ButtomNavPageState extends State<ButtomNavPage> {
  int _selectedIndex = 0;
  final _Pages = [const Home(), const Search(), const Profile()];

  void onTap(int newIndex) {
    setState(() {
      _selectedIndex = newIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.star, color: Colors.white, size: 24),
            SizedBox(width: 8),
            Text(
              'Creative App',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        centerTitle: true,
        backgroundColor: Colors.purpleAccent,
      ),

      body: _Pages[_selectedIndex],

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.purpleAccent),
              child: Center(
                child: Text(
                  'Creative App',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home, size: 30),
              title: const Text('Home', style: TextStyle(fontSize: 20)),
              onTap: () {
                Navigator.pop(context);
                onTap(0);
              },
            ),
            ListTile(
              leading: const Icon(Icons.search, size: 30),
              title: const Text('Search', style: TextStyle(fontSize: 20)),
              onTap: () {
                Navigator.pop(context);
                onTap(1);
              },
            ),
            ListTile(
              leading: const Icon(Icons.person, size: 30),
              title: const Text('Profile', style: TextStyle(fontSize: 20)),
              onTap: () {
                Navigator.pop(context);
                onTap(2);
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.grey[200],
        onTap: onTap,
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.purpleAccent,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, size: 30),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search, size: 30),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, size: 30),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
