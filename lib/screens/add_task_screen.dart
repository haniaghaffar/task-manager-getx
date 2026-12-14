import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/task_controller.dart';
import '../models/task.dart';

class AddTaskScreen extends StatelessWidget {
  final Task? task;

  TextEditingController titleController = TextEditingController();

  AddTaskScreen({this.task}) {
    if (task != null) {
      titleController.text = task!.title;
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TaskController>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text(task == null ? "Add Task" : "Edit Task",
            style: TextStyle(color: Colors.white, fontSize: 28)),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: "Task Title",
                hintText: "Enter task name",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.isEmpty) {
                  Get.rawSnackbar(
                    message: "Please enter task title",
                    snackPosition: SnackPosition.BOTTOM,
                  );
                } else if (task == null) {
                  controller.addTask(titleController.text);
                  Get.back();
                  Get.rawSnackbar(
                    message: "Task added successfully",
                    snackPosition: SnackPosition.BOTTOM,
                  );
                } else {
                  controller.editTask(task!.id, titleController.text);
                  Get.back();
                  Get.rawSnackbar(
                    message: "Task updated successfully",
                    snackPosition: SnackPosition.BOTTOM,
                  );
                }
              },
              child: Text(task == null ? "Add Task" : "Update Task",
                  style: TextStyle(fontSize: 20)),
            ),
          ],
        ),
      ),
    );
  }
}