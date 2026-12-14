import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/task_controller.dart';
import '../models/task.dart';
import 'add_task_screen.dart';

class TaskListScreen extends StatelessWidget {
  void showDeleteDialog(
      BuildContext context, TaskController controller, Task task) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Delete Task"),
          content: Text("Are you sure you want to delete this task?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                controller.deleteTask(task.id);
                Navigator.pop(context);
                Get.rawSnackbar(
                  message: "Task deleted successfully",
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
              child: Text("Delete"),
            ),
          ],
        );
      },
    );
  }

  void showOptionsSheet(
      BuildContext context, TaskController controller, Task task) {
    showModalBottomSheet(
      context: context,
      builder: (sheetContext) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.edit),
              title: Text("Edit"),
              onTap: () {
                Navigator.pop(sheetContext);
                Get.to(() => AddTaskScreen(task: task));
              },
            ),
            ListTile(
              leading: Icon(Icons.delete, color: Colors.red),
              title: Text("Delete"),
              onTap: () {
                Navigator.pop(sheetContext);
                showDeleteDialog(context, controller, task);
              },
            ),
            ListTile(
              leading: Icon(Icons.check_circle, color: Colors.green),
              title: Text("Mark as Complete"),
              onTap: () {
                Navigator.pop(sheetContext);
                controller.markAsComplete(task.id);
                Get.rawSnackbar(
                  message: "Task completed successfully",
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TaskController>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Text("Task Manager",
            style: TextStyle(color: Colors.white, fontSize: 28)),
      ),
      body: Column(
        children: [
          SizedBox(height: 10),

          // Summary with GetBuilder
          GetBuilder<TaskController>(
            id: 'summary',
            builder: (controller) {
              return Text(
                "Total: ${controller.tasks.length}   Done: ${controller.doneCount}",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              );
            },
          ),

          SizedBox(height: 10),

          // Filter buttons
          Obx(() {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ChoiceChip(
                  label: Text("All"),
                  selected: controller.filter.value == "All",
                  onSelected: (value) {
                    controller.filter.value = "All";
                  },
                ),
                SizedBox(width: 10),
                ChoiceChip(
                  label: Text("Done"),
                  selected: controller.filter.value == "Done",
                  onSelected: (value) {
                    controller.filter.value = "Done";
                  },
                ),
                SizedBox(width: 10),
                ChoiceChip(
                  label: Text("Pending"),
                  selected: controller.filter.value == "Pending",
                  onSelected: (value) {
                    controller.filter.value = "Pending";
                  },
                ),
              ],
            );
          }),

          SizedBox(height: 10),

          // Task list with Obx
          Expanded(
            child: Obx(() {
              if (controller.filteredTasks.isEmpty) {
                return Center(
                  child: Text("No tasks yet",
                      style: TextStyle(fontSize: 20)),
                );
              }
              return ListView.builder(
                itemCount: controller.filteredTasks.length,
                itemBuilder: (context, index) {
                  var task = controller.filteredTasks[index];
                  return ListTile(
                    title: Text(
                      task.title,
                      style: TextStyle(fontSize: 22),
                    ),
                    subtitle:
                    Text(task.isDone ? "Completed" : "Pending"),
                    trailing: IconButton(
                      icon: Icon(Icons.more_vert),
                      onPressed: () {
                        showOptionsSheet(context, controller, task);
                      },
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        child: Icon(Icons.add, color: Colors.white),
        onPressed: () {
          Get.to(() => AddTaskScreen());
        },
      ),
    );
  }
}