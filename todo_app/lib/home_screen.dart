import 'package:flutter/material.dart';

import 'todo_service.dart'; // Import your service

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  _TodoScreenState createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final TodoService _todoService = TodoService();
  List<dynamic> todos = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchTodos();
  }

  // Fetch todos from API
  fetchTodos() async {
    try {
      setState(() {
        isLoading = true;
      });
      final todoList = await _todoService.getTodos();
      setState(() {
        todos = todoList;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      print('Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My Todos')),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : todos.isEmpty
          ? Center(child: Text('No todos yet!'))
          : ListView.builder(
              itemCount: todos.length,
              itemBuilder: (context, index) {
                final todo = todos[index];
                return ListTile(
                  leading: Checkbox(
                    value: todo['completed'],
                    onChanged: (value) {
                      // Update todo when checkbox is tapped
                      updateTodo(todo['id'], todo['title'], value!);
                    },
                  ),
                  title: Text(
                    todo['title'],
                    style: TextStyle(
                      decoration: todo['completed']
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () {
                      // Delete todo
                      deleteTodo(todo['id']);
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add new todo
          showAddTodoDialog();
        },
        child: Icon(Icons.add),
      ),
    );
  }

  // Update todo
  updateTodo(int id, String title, bool completed) async {
    try {
      await _todoService.updateTodo(id, title, completed);
      fetchTodos(); // Refresh the list
    } catch (e) {
      print('Error updating todo: $e');
    }
  }

  // Delete todo
  deleteTodo(int id) async {
    try {
      await _todoService.deleteTodo(id);
      fetchTodos(); // Refresh the list
    } catch (e) {
      print('Error deleting todo: $e');
    }
  }

  // Show dialog to add new todo
  showAddTodoDialog() {
    final TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Add New Todo'),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(hintText: 'Enter todo title'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                if (controller.text.isNotEmpty) {
                  createTodo(controller.text);
                  Navigator.pop(context);
                }
              },
              child: Text('Add'),
            ),
          ],
        );
      },
    );
  }

  // Create new todo
  createTodo(String title) async {
    try {
      await _todoService.createTodo(title);
      fetchTodos(); // Refresh the list
    } catch (e) {
      print('Error creating todo: $e');
    }
  }
}
