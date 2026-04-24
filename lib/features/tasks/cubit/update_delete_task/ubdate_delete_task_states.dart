abstract class UpdateDeleteTaskStates {}

class UpdateDeleteTaskInitial extends UpdateDeleteTaskStates {}

// Update States
class UpdateTaskLoading extends UpdateDeleteTaskStates {}
class UpdateTaskSuccess extends UpdateDeleteTaskStates {
  final String message;
  UpdateTaskSuccess({required this.message});
}
class UpdateTaskError extends UpdateDeleteTaskStates {
  final String error;
  UpdateTaskError({required this.error});
}

// Delete States
class DeleteTaskLoading extends UpdateDeleteTaskStates {}
class DeleteTaskSuccess extends UpdateDeleteTaskStates {
  final String message;
  DeleteTaskSuccess({required this.message});
}
class DeleteTaskError extends UpdateDeleteTaskStates {
  final String error;
  DeleteTaskError({required this.error});
}