import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repos/task_repo.dart';
import 'add_task_states.dart';

class AddTaskCubit extends Cubit<AddTaskStates> {
  final TaskRepo taskRepo;

  AddTaskCubit(this.taskRepo) : super(AddTaskInitial());

  static AddTaskCubit get(context) => BlocProvider.of(context);

  // Function to send data to Repo
  Future<void> addNewTask({
    required String title,
    required String description,
  }) async {
    emit(AddTaskLoading());

    final result = await taskRepo.addTask(
      title: title,
      description: description,
    );

    result.fold(
          (error) => emit(AddTaskError(error: error)),
          (successMessage) => emit(AddTaskSuccess(message: successMessage)),
    );
  }
}