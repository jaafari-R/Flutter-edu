import 'package:flutter/material.dart';
import 'package:todo_list/TodoList/create_task.dart';
import 'package:todo_list/TodoList/todo_list.dart';

class TodoListApp extends StatefulWidget {
  const TodoListApp({super.key});
  
  @override
  State<StatefulWidget> createState() => _TodolistAppState();
}

class _TodolistAppState extends State<TodoListApp> {
  final List<String> _todoList = [
    "Learn Flutter Fundamentals",
    "Learn Flutter Widgets",
    "Learn API calls with Flutter",
    "Learn Flutter UI Design"
  ];
  
  void _removeTask(int index) {
    setState(() {
      _todoList.removeAt(index);
    });
  }
  
  void _addTask(taskText) {
    setState(() {
      _todoList.add(taskText);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.black,
        brightness: Brightness.dark,
      ),
      home: Scaffold(
          body: Column(
          children: [
            TodoListCreatePage(addTask: _addTask),
            TodoListPage(todoList: _todoList, removeTask: _removeTask),
          ],
        ) 
      )
    );
  }

}