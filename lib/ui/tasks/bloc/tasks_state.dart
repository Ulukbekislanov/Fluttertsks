part of 'tasks_bloc.dart';

sealed class TasksState extends Equatable {
  const TasksState();

  @override
  List<Object?> get props => [];
}

class TasksInitial extends TasksState {}

class LoadingTasksState extends TasksState {}

class LoadedTasksState extends TasksState {
  final List<TasksModel> listTasks;

  const LoadedTasksState({required this.listTasks});

  @override
  List<Object?> get props => [listTasks];
}

class ErrorTasksState extends TasksState {}