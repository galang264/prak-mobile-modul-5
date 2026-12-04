import 'package:flutter/material.dart';
import 'mylisttile.dart';

void main() {
  runApp(const MyListTile());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}
class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }
  void onPressed(BuildContext pcontext) {
    _incrementCounter();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text("Counter: $_counter"),
            ElevatedButton(
              onPressed: () => onPressed(context),
              child: const Text('Elevated'),
            ),
            FilledButton(
              onPressed: () => onPressed(context),
              child: const Text('Filled'),
            ),
            FilledButton.tonal(
              onPressed: () => onPressed(context),
              child: const Text('Filled Tonal'),
            ),
            OutlinedButton(
              onPressed: () => onPressed(context),
              child: const Text('Outlined'),
            ),
            TextButton(
              onPressed: () => onPressed(context),
              child: const Text('Text'),
            ),
            IconButton(
              icon: const Icon(Icons.volume_up),
              tooltip: 'Increase volume by 10',
              onPressed: () => onPressed(context),
            ),
          ],
        ),
      ),
    );
  }
}