import 'package:get/get.dart';
import '../db/db_helper.dart';
import '../models/task.dart';

class TaskController extends GetxController {
  RxList<Task> taskList = <Task>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Initialize database when the app starts
    DBHelper.initDb();
    // Load tasks from the database
    getTasks();
  }

  Future<int> addTask({required Task task}) async {
    int id = await DBHelper.insertTask(task);
    if (id != -1) {
      taskList.add(task);
    } else {
      // Handle insertion failure
      print("Failed to insert task");
    }
    return id; // Return the inserted task ID or another meaningful value
  }

  void getTasks() async {
    List<Task> tasks = await DBHelper.getTasks();
    taskList.assignAll(tasks);
  }

  void deleteTask(Task task) async {
    int count = await DBHelper.deleteTask(task.id!);
    if (count > 0) {
      taskList.remove(task);
    } else {
      // Handle deletion failure
      print("Failed to delete task");
    }
  }

  Future<void> updateTask(Task task) async { // Ensure this is Future<void>
    int count = await DBHelper.updateTask(task);
    if (count > 0) {
      // Find and update the task in the list
      int index = taskList.indexWhere((t) => t.id == task.id);
      if (index != -1) {
        taskList[index] = task;
      }
    } else {
      // Handle update failure
      print("Failed to update task");
    }
  }


  // Method to toggle the completion status of a task
  void toggleTaskCompletion(Task task) async {
    task.isCompleted = task.isCompleted == 1 ? 0 : 1; // Toggle between completed and not completed
    updateTask(task); // Update the task in the database
    // Optional: You could re-fetch the tasks here if you want to refresh the list
  }
}
