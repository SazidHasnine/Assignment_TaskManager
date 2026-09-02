import 'package:assignment_taskmanager/providers/task_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Task Manager'),
        centerTitle: true,
      ),
      body: Column(
        children: [

        ],
      ),
    );
  }

  Widget _buildStatistics(BuildContext context){
    return Consumer<TaskProvider>(
      builder: (context, provider, child) {
        return Container(
          padding: const EdgeInsets.all(16),
          color: Theme.of(context).primaryColor.withOpacity(0.1),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _statItem(label: 'Total', count: provider.totalTasks, color: Colors.blue),
              _statItem(label: 'Completed', count: provider.completedTasks, color: Colors.green),
              _statItem(label: 'Pending', count: provider.pendingTasks, color: Colors.red),
            ],
          ),

        );
      }
    );
  }

  Widget _statItem({
    required String label,
    required int count,
    required Color color}){

    return Column(
      children: [
        Text(
          '$count',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: color,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

}
