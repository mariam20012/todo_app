import 'package:dartz/dartz.dart';
import 'package:todo_app/core/network/api_helper.dart';
import 'package:todo_app/features/home/data/models/get_task_response_model.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/end_points.dart';
import '../../../auth/data/models/user_model.dart';
import '../models/task_model.dart';

class HomeRepo {
  APIHelper apiHelper = APIHelper();// Made it final for better practice

  Future<Either<String, List<TaskModel>>> getTasks() async {
    try {
      var response = await apiHelper.getRequest(
          endPoint: EndPoints.myTasks,);

      if (response.status) {
        final getTasksModel = GetTasksReponseModel.fromJson(response.data);
        return right(getTasksModel.tasks ?? []);
      } else {
        return left(response.message);
      }
    } catch (e) {
      return left(ApiResponse.fromError(e).message);
    }
  }

  Future<Either<String, UserModel>> getUserData() async {
    try {
      var response = await apiHelper.getRequest(
          endPoint: EndPoints.getUserData, );

      if (response.status) {
        // Safe access to the 'user' map
        final userData = response.data['user'];
        if (userData != null) {
          return right(UserModel.fromJson(userData));
        }
        return left("User data not found in response");
      } else {
        return left(response.message);
      }
    } catch (e) {
      return left(ApiResponse.fromError(e).message);
    }
  }
}