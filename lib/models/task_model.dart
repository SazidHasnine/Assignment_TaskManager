class TaskModel {
  final String id;
  final String title;
  final String description;
  bool isCompleted;

  TaskModel({
    required this.id,
    required this.title,
    this.description = '',
    this.isCompleted = false
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'isCompleted': isCompleted
    };
  }

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
        id: json['id'],
        title: json['title'],
        description: json['description'],
        isCompleted: json['isCompleted']
    );
  }
}