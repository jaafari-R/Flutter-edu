import 'package:flutter/material.dart';

class TodoListPage extends StatefulWidget {
  final List<String> todoList; 
  final void Function(int) removeTask;

  const TodoListPage({super.key, required this.todoList, required this.removeTask});
  
  @override
  State<TodoListPage> createState() => _TodoListPageState();
}

class _TodoListPageState extends State<TodoListPage> {

  
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: widget.todoList.length, 
      itemBuilder: (context, index) {
        final item = widget.todoList[index];
        return ListTile(
          title: Center(child: Text(item, )),
          onTap: () => widget.removeTask(index),
        );
      }
    );
  }

  
}