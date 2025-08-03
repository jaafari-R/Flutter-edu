import 'package:flutter/material.dart';

class TodoListCreatePage extends StatefulWidget {
  final void Function(String) addTask;
  const TodoListCreatePage({super.key, required this.addTask});

  @override
  State<TodoListCreatePage> createState() => _TodolistCreatePageState();
}

class _TodolistCreatePageState extends State<TodoListCreatePage>{
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(Object context) {
    return Column ( 
      children: [
        Row(
          children: [
            Text("Task Content:"),
            SizedBox(width: 10),
            Expanded(child: 
              TextField(
                controller: _controller,
              )
            )
          ],
        ),
        ElevatedButton(
          child: Text("Add Task!"),
          onPressed: () {
            widget.addTask(_controller.text);
            _controller.text = "";
          },
        )
      ]
    );
  }
}
