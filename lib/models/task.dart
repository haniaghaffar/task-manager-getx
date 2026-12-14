class Task {
  int id;
  String title;
  bool isDone;
  Task(this.id, this.title, this.isDone);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'isDone': isDone,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      map['id'],
      map['title'],
      map['isDone'],
    );
  }
}