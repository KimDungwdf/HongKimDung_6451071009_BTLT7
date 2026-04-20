import 'dart:convert';
import '../models/task_model.dart';
import '../services/api_service.dart';

class TaskRepository {
  final ApiService _apiService = ApiService();

  Future<List<TaskModel>> fetchTasks() async {
    final response = await _apiService.getTasksRaw();
    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => TaskModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load tasks');
    }
  }

  Future<bool> deleteTask(int id) async {
    final response = await _apiService.deleteTaskRaw(id);
    return response.statusCode == 200;
  }
}