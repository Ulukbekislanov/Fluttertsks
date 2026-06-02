import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_18/ui/tasks/bloc/tasks_bloc.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  final TasksBloc _tasksBloc = TasksBloc();

  @override
  void initState() {
    super.initState();
    _tasksBloc.add(GetTasksEvent());
  }

  @override
  void dispose() {
    _tasksBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tasks list',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 91, 234, 126),
      ),
      body: BlocBuilder<TasksBloc, TasksState>(
        bloc: _tasksBloc,
        builder: (context, state) {
          if (state is LoadingTasksState) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is LoadedTasksState) {
            return ListView.builder(
              itemCount: state.listTasks.length,
              itemBuilder: (context, index) {
                final task = state.listTasks[index];

                return ListTile(
                  title: Text(task.todo),
                  trailing: Icon(
                    task.completed
                        ? Icons.check_circle
                        : Icons.circle_outlined,
                    color: task.completed ? Colors.green : Colors.grey,
                  ),
                );
              },
            );
          }

          if (state is ErrorTasksState) {
            return const Center(
              child: Text(
                'Error',
                style: TextStyle(fontSize: 36, color: Colors.red),
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}