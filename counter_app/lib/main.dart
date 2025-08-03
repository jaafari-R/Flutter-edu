import 'package:flutter/material.dart';

void main() {
  runApp(const CounterApp());
}

class CounterApp extends StatefulWidget {
  const CounterApp({super.key});

  @override
  State<CounterApp> createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {
  int _counter = 0;

  void _add(int amt) {
    setState(() {
      _counter += amt;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            verticalDirection: VerticalDirection.down,
            children: [
              Text('$_counter'),
              ElevatedButton(
                child: Icon(Icons.add),
                onPressed: () => _add(1)
              ),
              ElevatedButton(
                child: Icon(Icons.remove),
                onPressed: () => _add(-1),
              )
            ],
          ),
        ),
      )
    );
  }
}
