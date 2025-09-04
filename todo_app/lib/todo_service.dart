import 'dart:convert';

import 'package:http/http.dart' as http;

class TodoService {
  final String baseUrl = "http://192.168.0.103:3000";

  // GET all todos
  Future<List<dynamic>> getTodos() async {
    final response = await http.get(Uri.parse("$baseUrl/todos"));
    return jsonDecode(response.body);
  }

  // CREATE new todo
  Future<Map<String, dynamic>> createTodo(String title) async {
    final response = await http.post(
      Uri.parse("$baseUrl/todos"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"title": title}),
    );
    return jsonDecode(response.body);
  }

  // Update todo
  Future<Map<String, dynamic>> updateTodo(
    int id,
    String title,
    bool completed,
  ) async {
    final response = await http.put(
      Uri.parse('$baseUrl/todos/$id'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'title': title, 'completed': completed}),
    );
    return json.decode(response.body);
  }

  // Delete todo
  Future<void> deleteTodo(int id) async {
    await http.delete(Uri.parse('$baseUrl/todos/$id'));
  }
}
