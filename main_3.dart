import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const NavigationBarPage(),
    ),
  );
}
class NavigationBarPage extends StatefulWidget {
  const NavigationBarPage({super.key});
  @override
  State<NavigationBarPage> createState() => _NavigationBarPageState();
}
class _NavigationBarPageState extends State<NavigationBarPage> {
  int _currentPageIndex = 0;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentPageIndex,
        indicatorColor: Colors.amber,
        onDestinationSelected: (index) {
          setState(() {
            _currentPageIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Badge(child: Icon(Icons.notifications_sharp)),
            label: 'Notifications',
          ),
          NavigationDestination(
            icon: Badge(label: Text('2'), child:
            Icon(Icons.messenger_sharp)),
            label: 'Messages',
          ),
        ],
      ),
      body: SafeArea(
        child: <Widget>[
          Card(
            shadowColor: Colors.transparent,
            margin: const EdgeInsets.all(8),
            child: SizedBox.expand(
              child: Center(
                child: Text('Home page', style:
                theme.textTheme.titleLarge),
              ),
            ),
          ),
          const NotificationsPage(),
          const MessagesPage(),
        ][_currentPageIndex],
      ),
    );
  }
}
class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(8),
      children: const [
        Card(
          child: ListTile(
            leading: Icon(Icons.notifications_sharp),
            title: Text('Notification 1'),
            subtitle: Text('This is a notification'),
          ),
        ),
        Card(
          child: ListTile(
            leading: Icon(Icons.notifications_sharp),
            title: Text('Notification 2'),
            subtitle: Text('This is a notification'),
          ),
        ),
      ],
    );
  }
}
class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView.builder(
      reverse: true,
      itemCount: 2,
      itemBuilder: (context, index) {
        final isOutgoing = index == 0;
        return Align(
          alignment:
          isOutgoing ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              isOutgoing ? 'Hello' : 'Hi!',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onPrimary,
              ),
            ),
          ),
        );
      },
    );
  }
}