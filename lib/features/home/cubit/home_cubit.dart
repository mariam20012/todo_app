import 'package:flutter_bloc/flutter_bloc.dart';
import '../../auth/data/models/user_model.dart';
import '../data/models/task_model.dart';
import '../data/repo/home_repo.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeStates> {
  final HomeRepo homeRepo;
  HomeCubit(this.homeRepo) : super(HomeInitialState());

  static HomeCubit get(context) => BlocProvider.of(context);

  Future<void> getHomeData() async {
    emit(HomeLoadingState());

    final results = await Future.wait([
      homeRepo.getUserData(),
      homeRepo.getTasks(),
    ]);

    final userResult = results[0];
    final tasksResult = results[1];

    userResult.fold(
          (userError) => emit(HomeErrorState(userError)),
          (userModel) {
        tasksResult.fold(
              (tasksError) => emit(HomeErrorState(tasksError)),
              (tasksList) {
            emit(HomeSuccessState(
              user: userModel as UserModel ,
              tasks: tasksList as List<TaskModel>,
            ));
          },
        );
      },
    );
  }
}