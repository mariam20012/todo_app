import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/core/cache/cache_helper.dart';
import 'package:todo_app/features/user/cubits/user/user_states.dart';

import '../../data/repos/user_repo.dart';

class UserCubit extends Cubit<UserState> {
  final UserRepo userRepo;
  UserCubit(this.userRepo) : super(UserInitial());

  static UserCubit get(context) => BlocProvider.of(context);

  var nameController = TextEditingController();
  var oldPasswordController = TextEditingController();
  var newPasswordController = TextEditingController();
  var confirmPasswordController = TextEditingController();

  void updateProfile() async {
    emit(UpdateProfileLoading());
    final result = await userRepo.updateProfile(name: nameController.text);
    result.fold(
          (error) => emit(UpdateProfileError(error)),
          (message) {
            CacheHelper.setValue('username', nameController.text);
            emit(UpdateProfileSuccess(message));
        }
    );
  }

  void changePassword() async {
    emit(ChangePasswordLoading());
    final result = await userRepo.changePassword(
      oldPassword: oldPasswordController.text,
      newPassword: newPasswordController.text,
      confirmPassword: confirmPasswordController.text,
    );
    result.fold(
          (error) => emit(ChangePasswordError(error)),
          (message) => emit(ChangePasswordSuccess(message)),
    );
  }
}