import 'package:dartz/dartz.dart';

import '../../../../core/network/api_helper.dart';
import '../../../../core/network/end_points.dart';
import '../../../home/data/models/task_model.dart';

class TaskRepo {
  final APIHelper apiHelper;

  TaskRepo(this.apiHelper);

  // 1. Function to add a new task
  Future<Either<String, String>> addTask({
    required String title,
    required String description,
    String? imagePath, // Optional if your API supports image uploading
  }) async {
    try {
      final response = await apiHelper.postRequest(
        endPoint: EndPoints.newTask,
        data: {
          'title': title,
          'description': description,
          // 'image': imagePath, // Uncomment if you are sending an image
        },
      );

      if (response.status) {
        return const Right('Task added successfully');
      } else {
        return Left(response.message);
      }
    } catch (e) {
      return Left('Unexpected error: ${e.toString()}');
    }
  }

  // 2. Function to fetch all tasks (to refresh the Home Screen)
  Future<Either<String, List<TaskModel>>> getTasks() async {
    try {
      final response = await apiHelper.getRequest(
        endPoint: EndPoints.myTasks,
      );

      if (response.status) {
        final List<dynamic> data = response.data;
        final tasks = data.map((json) => TaskModel.fromJson(json)).toList();
        return Right(tasks);
      } else {
        return Left(response.message);
      }
    } catch (e) {
      return Left('Failed to fetch tasks: ${e.toString()}');
    }
  }

  // 1. Update Task
  Future<Either<String, String>> updateTask({
    required int taskId,
    required String title,
    required String desc,
  }) async {
    try {
      final response = await apiHelper.putRequest(
        endPoint: '${EndPoints.updateTask}/$taskId',
        data: {
          'title': title,
          'description': desc,
        },
      );

      if (response.status) {
        return const Right('Task updated successfully');
      } else {
        return Left(response.message);
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

// 2. Delete Task
  Future<Either<String, String>> deleteTask(int taskId) async {
    try {
      final response = await apiHelper.deleteRequest(
        endPoint: '${EndPoints.deleteTask}/$taskId',
      );

      if (response.status) {
        return const Right('Task deleted successfully');
      } else {
        return Left(response.message);
      }
    } catch (e) {
      return Left(e.toString());
    }
  }
}