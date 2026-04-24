import 'package:dio/dio.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/network/api_helper.dart';
import '../../../../core/network/end_points.dart';

class UserRepo {
  final APIHelper apiHelper;
  UserRepo(this.apiHelper);

  Future<Either<String, String>> updateProfile({required String name}) async {
    try {
      final response = await apiHelper.putRequest(
        endPoint: EndPoints.updateProfile,
        data:{'usename': name},
      );
      return response.status ? Right(response.message) : Left(response.message);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, String>> changePassword({
    required String oldPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    try {
      final response = await apiHelper.postRequest(
        endPoint: EndPoints.changePassword,
        data: {
          'current_password': oldPassword,
          'new_password': newPassword,
          'new_password_confirm': confirmPassword,
        },
      );
      return response.status ? Right(response.message) : Left(response.message);
    } catch (e) {
      return Left(e.toString());
    }
  }
}