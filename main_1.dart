import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const NavigationDrawerPage(),
    ),
  );
}
class NavigationDrawerPage extends StatefulWidget {
  const NavigationDrawerPage({super.key});
  @override
  State<NavigationDrawerPage> createState() =>
      _NavigationDrawerPageState();
}
class _NavigationDrawerPageState extends State<NavigationDrawerPage> {
  int _selectedIndex = 0;
  static const _pages = [
    Center(child: Text(' Halaman Home')),
    Center(child: Text(' Halaman Laporan')),
    Center(child: Text('⚙ Halaman Settings')),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('NavigationDrawer Demo')),
      drawer: NavigationDrawer(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
          Navigator.pop(context);
        },
        children: const [
          DrawerHeader(
            child: Text(
              'Menu Utama',
              style: TextStyle(fontSize: 20, fontWeight:
              FontWeight.bold),
            ),
          ),
          NavigationDrawerDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: Text('Home'),
          ),
          NavigationDrawerDestination(
            icon: Icon(Icons.description_outlined),
            selectedIcon: Icon(Icons.description),
            label: Text('Laporan'),
          ),
          NavigationDrawerDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: Text('Settings'),
          ),
        ],
      ),
      body: _pages[_selectedIndex],
    );
  }
}