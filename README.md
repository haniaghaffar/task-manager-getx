# Task Manager with GetX

A simple task manager app made in Flutter. State management is done with GetX, and tasks are saved on the phone with GetStorage, so they are still there when the app is opened again.

## Features

- Add a new task from the + button
- Edit a task (the same screen opens in edit mode with the old title)
- Delete a task with a confirmation alert
- Mark a task as complete
- Filter tasks: All, Done, Pending
- Total and Done count at the top
- A small notification at the bottom after add, edit, delete and complete
- Tasks are saved locally with GetStorage (no dummy data, the list starts empty)

## How it works

- One `TaskController` holds all the tasks in an `RxList`.
- The controller is created in `TaskBinding` with `Get.lazyPut`, and both screens get the same controller with `Get.find<TaskController>()`.
- Every task has an `id`. Edit, delete and mark as complete pass the task id, and the controller finds that task by id.
- The task list and filter use `Obx`, so they update automatically when the list changes.
- The Total/Done summary uses `GetBuilder` with id `'summary'` and updates with `update(['summary'])`.
- Edit, delete and mark as complete are in a bottom sheet on each task.
- Tasks are saved with `toMap()` and loaded back with `Task.fromMap()`.

## Project structure

```
lib
  main.dart
  models
    task.dart
  controllers
    task_controller.dart
  bindings
    task_binding.dart
  screens
    task_list_screen.dart
    add_task_screen.dart
```

## Packages used

- get
- get_storage

## How to run

```
flutter pub get
flutter run
```

Made by Hania Ghaffar while learning Flutter and GetX.
