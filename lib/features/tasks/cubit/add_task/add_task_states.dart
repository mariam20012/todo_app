abstract class AddTaskStates {}

class AddTaskInitial extends AddTaskStates {}

class AddTaskLoading extends AddTaskStates {}

class AddTaskSuccess extends AddTaskStates {
  final String message;
  AddTaskSuccess({required this.message});
}

class AddTaskError extends AddTaskStates {
  final String error;
  AddTaskError({required this.error});
}