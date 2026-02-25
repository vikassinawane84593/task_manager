import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/task_model.dart';

class ApiService {

  final String baseUrl = "https://jsonplaceholder.typicode.com/todos";

  Future<List<Task>> fetchTasks() async {

    try {
      final response = await http.get(
        Uri.parse(baseUrl),
        headers: {
          "Accept": "application/json",
          "User-Agent": "Flutter-App",
        },
      );



      if (response.statusCode == 200) {

        final List<dynamic> jsonData = jsonDecode(response.body);

        return jsonData
            .map((item) => Task.fromJson(item))
            .toList();

      } else {
        throw Exception("Server Error: ${response.statusCode}");
      }

    } catch (e) {

      throw Exception("Failed to load tasks");
    }
  }
}