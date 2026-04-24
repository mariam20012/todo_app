import '../../auth/data/models/user_model.dart';
import '../data/models/task_model.dart';

abstract class HomeStates {}

class HomeInitialState extends HomeStates {}

class HomeLoadingState extends HomeStates {}

class HomeSuccessState extends HomeStates {
  final List<TaskModel> tasks;
  final UserModel user;
  HomeSuccessState({required this.tasks, required this.user});
}

class HomeErrorState extends HomeStates {
  final String error;
  HomeErrorState(this.error);
}