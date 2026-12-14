import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../models/task.dart';

class TaskController extends GetxController {
  final box = GetStorage();

  var tasks = <Task>[].obs;

  var filter = "All".obs;

  int _nextId = 1;

  @override
  void onInit() {
    super.onInit();
    loadTasks();
  }

  void loadTasks() {
    var savedTasks = box.read('tasks');
    if (savedTasks != null) {
      tasks.assignAll(
        (savedTasks as List)
            .map((task) => Task.fromMap(Map<String, dynamic>.from(task)))
            .toList(),
      );
    }
    _nextId = box.read('nextId') ?? 1;
  }

  void saveTasks() {
    box.write('tasks', tasks.map((task) => task.toMap()).toList());
    box.write('nextId', _nextId);
  }

  List<Task> get filteredTasks {
    if (filter.value == "Done") {
      return tasks.where((task) => task.isDone).toList();
    } else if (filter.value == "Pending") {
      return tasks.where((task) => !task.isDone).toList();
    } else {
      return tasks;
    }
  }

  void addTask(String title) {
    tasks.add(Task(_nextId++, title, false));
    saveTasks();
    update(['summary']);
  }

  void editTask(int id, String title) {
    var task = tasks.firstWhere((task) => task.id == id);
    task.title = title;
    tasks.refresh();
    saveTasks();
  }

  void deleteTask(int id) {
    tasks.removeWhere((task) => task.id == id);
    saveTasks();
    update(['summary']);
  }

  void markAsComplete(int id) {
    var task = tasks.firstWhere((task) => task.id == id);
    task.isDone = true;
    tasks.refresh();
    saveTasks();
    update(['summary']);
  }

  int get doneCount => tasks.where((task) => task.isDone).length;
}