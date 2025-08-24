class ActivityLog {
  final int id;
  final String title;
  final String body;

  ActivityLog({required this.id, required this.title, required this.body});

  factory ActivityLog.fromJson(Map<String, dynamic> json) {
    return ActivityLog(
      id: json['id'],
      title: json['title'],
      body: json['body'],
    );
  }
}
