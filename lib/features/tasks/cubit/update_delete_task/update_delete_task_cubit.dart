import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/features/tasks/cubit/update_delete_task/ubdate_delete_task_states.dart';

import '../../data/repos/task_repo.dart';

class UpdateDeleteTaskCubit extends Cubit<UpdateDeleteTaskStates> {
  final TaskRepo taskRepo;

  UpdateDeleteTaskCubit(this.taskRepo) : super(UpdateDeleteTaskInitial());

  static UpdateDeleteTaskCubit get(context) => BlocProvider.of(context);

  // --- Update Task Method ---
  Future<void> updateExistingTask({
    required int taskId,
    required String title,
    required String description,
  }) async {
    emit(UpdateTaskLoading());

    final result = await taskRepo.updateTask(
      taskId: taskId,
      title: title,
      desc: description,
    );

    result.fold(
          (error) => emit(UpdateTaskError(error: error)),
          (message) => emit(UpdateTaskSuccess(message: message)),
    );
  }

  // --- Delete Task Method ---
  Future<void> removeTask({required int taskId}) async {
    emit(DeleteTaskLoading());

    final result = await taskRepo.deleteTask(taskId);

    result.fold(
          (error) => emit(DeleteTaskError(error: error)),
          (message) => emit(DeleteTaskSuccess(message: message)),
    );
  }
}