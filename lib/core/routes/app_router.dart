import 'package:flutter/material.dart';
import 'package:todo_app/features/auth/views/login_screen.dart';
import 'package:todo_app/features/home/data/models/task_model.dart';
import 'package:todo_app/features/home/views/onboarding_screen.dart';
import 'package:todo_app/features/auth/views/register_screen.dart';
import 'package:todo_app/features/home/views/home_screen.dart';
import 'package:todo_app/features/tasks/views/add_task_view.dart';
import 'package:todo_app/features/tasks/views/done_task.dart';
import 'package:todo_app/features/tasks/views/edit_task.dart';
import 'package:todo_app/features/user/views/Update_profile_screen.dart';
import 'package:todo_app/features/user/views/change_password_screen.dart';
import 'package:todo_app/features/user/views/language_screen.dart';
import 'package:todo_app/features/user/views/profile_properties.dart';

import '../../features/auth/data/models/user_model.dart';
import '../../features/home/views/splash_screen.dart';
import '../../features/home/views/empty_home.dart';
import 'app_routes.dart';
class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch(settings.name){
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case AppRoutes.welcome:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case AppRoutes.register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const TaskyHome());
      case AppRoutes.emptyHome:
        return MaterialPageRoute(builder: (_) => const EmptyHome());
      case AppRoutes.profile:
        return MaterialPageRoute(builder: (_) =>  ProfileProperties());
      case AppRoutes.updateProfile:
        return MaterialPageRoute(builder: (_) => const UpdateProfileScreen());
      case AppRoutes.changePassword:
        return MaterialPageRoute(builder: (_) => const ChangePasswordScreen());
      case AppRoutes.settings:
        return MaterialPageRoute(builder: (_) => const LanguageScreen());
      case AppRoutes.addTask:
        return MaterialPageRoute(builder: (_) => const AddTaskScreen());
      case AppRoutes.editTask:
        final task = settings.arguments as TaskModel;
        return MaterialPageRoute(builder: (_) => EditTask(task: task),);
      case AppRoutes.doneTask:
        return MaterialPageRoute(builder: (_) => const DoneTask());
      default:
        return MaterialPageRoute(builder: (_) => Scaffold(
          body: Center (child: Text('No route defined for ${settings.name}'),),
        ),
        );

    }
  }
}