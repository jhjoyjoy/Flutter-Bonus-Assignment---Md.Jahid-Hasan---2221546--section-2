class Task {
  String id;
  String title;
  String subtitle;
  int icon;

  Task({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  factory Task.fromMap(Map<String, dynamic> data, String id) {
    return Task(
      id: id,
      title: data['title'] ?? '',
      subtitle: data['subtitle'] ?? '',
      icon: data['icon'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'subtitle': subtitle,
      'icon': icon,
    };
  }
}