import 'package:flutter/material.dart';

class MyCommunication extends StatelessWidget {
  const MyCommunication({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyCommunicationPage(),
    );
  }
}
class MyCommunicationPage extends StatefulWidget {
  const MyCommunicationPage({super.key});
  @override
  State<MyCommunicationPage> createState() =>
      _MyCommunicationPageState();
}
class _MyCommunicationPageState extends State<MyCommunicationPage> {
  int _counter = 0;
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Flutter Demo Home Page'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: const Badge(
                label: Text('Your label'),
                backgroundColor: Colors.blueAccent,
                child: Icon(Icons.receipt),
              ),
              onPressed: _incrementCounter,
            ),
            const SizedBox(height: 20),
            IconButton(
              icon: Badge.count(
                count: _counter,
                child: const Icon(Icons.notifications),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Awesome Snackbar! $_counter'),
                    action: SnackBarAction(
                      label: 'Action',
                      onPressed: () {},
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}