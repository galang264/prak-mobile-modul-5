import 'package:flutter/material.dart';
import 'mycommunication.dart';
import 'mycontainment.dart';
import 'mylisttile.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gabungan 3 Navigasi Modul 5',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const CombinedNavigationPage(),
    );
  }
}

class CombinedNavigationPage extends StatefulWidget {
  const CombinedNavigationPage({super.key});

  @override
  State<CombinedNavigationPage> createState() => _CombinedNavigationPageState();
}

class _CombinedNavigationPageState extends State<CombinedNavigationPage> {
  int _selectedIndex = 0;

  // Sinkronisasi indeks antara NavigationDrawer dan NavigationBar
  void _onDestinationSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Navigasi 3: DefaultTabController + TabBar untuk sub-halaman pada menu pertama
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(_getAppBarTitle(_selectedIndex)),
          bottom: _selectedIndex == 0
              ? const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.notifications_active), text: 'Communication'),
              Tab(icon: Icon(Icons.widgets), text: 'Containment'),
              Tab(icon: Icon(Icons.list_alt), text: 'ListTile'),
            ],
          )
              : null,
        ),

        // Navigasi 1: NavigationDrawer (Menu Samping)
        drawer: NavigationDrawer(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (int index) {
            _onDestinationSelected(index);
            Navigator.pop(context); // Tutup drawer setelah item dipilih
          },
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(
                    Icons.navigation_rounded,
                    size: 40,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Praktikum Mobile Modul 5',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    ),
                  ),
                  Text(
                    'Drawer • BottomNav • TabBar',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    ),
                  ),
                ],
              ),
            ),
            const NavigationDrawerDestination(
              icon: Icon(Icons.tab_outlined),
              selectedIcon: Icon(Icons.tab),
              label: Text('Semua Komponen (Tabs)'),
            ),
            const NavigationDrawerDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard),
              label: Text('Containment'),
            ),
            const NavigationDrawerDestination(
              icon: Icon(Icons.view_list_outlined),
              selectedIcon: Icon(Icons.view_list),
              label: Text('ListTile'),
            ),
          ],
        ),

        // Konten utama mengikuti pilihan navigasi aktif
        body: _buildBody(),

        // Navigasi 2: NavigationBar (Bottom Navigation)
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: _onDestinationSelected,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.tab_outlined),
              selectedIcon: Icon(Icons.tab),
              label: 'Tabs',
            ),
            NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard),
              label: 'Containment',
            ),
            NavigationDestination(
              icon: Icon(Icons.view_list_outlined),
              selectedIcon: Icon(Icons.view_list),
              label: 'ListTile',
            ),
          ],
        ),
      ),
    );
  }

  String _getAppBarTitle(int index) {
    switch (index) {
      case 0:
        return 'Komponen Material 3';
      case 1:
        return 'Halaman Containment';
      case 2:
        return 'Halaman ListTile';
      default:
        return 'Modul 5';
    }
  }

  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
      // Menampilkan 3 file komponen sekaligus di dalam TabBarView
        return const TabBarView(
          children: [
            MyCommunication(),
            MyContainment(),
            MyListTile(),
          ],
        );
      case 1:
        return const MyContainment();
      case 2:
        return const MyListTile();
      default:
        return const MyCommunication();
    }
  }
}