import '../data/models/task_model.dart';
import '../data/repository/task_repository.dart';

class TaskController {
  final TaskRepository _repository = TaskRepository();

  Future<List<TaskModel>> getAllTasks() {
    return _repository.fetchTasks();
  }

  Future<bool> removeTask(int id) {
    return _repository.deleteTask(id);
  }
}