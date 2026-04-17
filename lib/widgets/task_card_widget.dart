
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_management_provider.dart';

class TaskCardWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final int icon;
  final String id;

  const TaskCardWidget({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(Icons.task, color: Colors.purpleAccent),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),

        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () {
            Provider.of<TaskManagementProvider>(context, listen: false)
                .deleteTask(id);
          },
        ),
      ),
    );
  }
}