/// Auto-generated Dart models inferred from REST API Response JSON examples.
/// Edit response examples in api/endpoints.json or the REST API panel to update.

class TaskItem {
  final int? id;
  final String? title;
  final String? status;

  const TaskItem({this.id, this.title, this.status});

  factory TaskItem.fromJson(Map<String, dynamic> json) {
    return TaskItem(
      id: json['id'] as int?,
      title: json['title'] as String?,
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'status': status,
      };
}
