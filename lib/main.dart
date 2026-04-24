import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:todo_app/core/cache/cache_helper.dart';
import 'package:todo_app/core/network/api_helper.dart';
import 'package:todo_app/core/translation/translation_helper.dart';
import 'package:todo_app/features/home/data/repo/home_repo.dart';
import 'package:todo_app/features/auth/views/register_screen.dart';
import 'package:todo_app/features/tasks/cubit/add_task/add_task_cubit.dart';
import 'package:todo_app/features/tasks/data/repos/task_repo.dart';
import 'package:todo_app/features/tasks/views/add_task_view.dart';
import 'package:todo_app/features/tasks/views/done_task.dart';
import 'package:todo_app/features/tasks/views/edit_task.dart';
import 'package:todo_app/features/home/views/empty_home.dart';
import 'package:todo_app/features/home/views/home_screen.dart';
import 'package:todo_app/features/user/cubits/settings/settings_states.dart';
import 'package:todo_app/features/user/views/language_screen.dart';
import 'package:todo_app/features/user/views/profile_properties.dart';
import 'core/routes/app_router.dart';
import 'core/routes/app_routes.dart';
import 'features/auth/cubits/login/login_cubit.dart';
import 'features/auth/cubits/register/register_cubit.dart';
import 'features/home/cubit/home_cubit.dart';
import 'features/home/views/splash_screen.dart';
import 'features/home/views/onboarding_screen.dart';
import 'features/auth/views/login_screen.dart';
import 'features/tasks/cubit/update_delete_task/update_delete_task_cubit.dart';
import 'features/user/cubits/settings/settings_cubit.dart';
import 'features/user/cubits/user/user_cubit.dart';
import 'features/user/data/repos/user_repo.dart';
import 'features/user/views/change_password_screen.dart';
import 'features/user/views/update_profile_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper.init();
  await APIHelper.init();
  runApp(const MyApp());

}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [

        BlocProvider(create: (context) => LoginCubit()),
        BlocProvider(create: (context) => RegisterCubit()),
        BlocProvider(create: (context) => HomeCubit(HomeRepo())..getHomeData()),
        BlocProvider(create: (context) => AddTaskCubit(TaskRepo(APIHelper()))),
        BlocProvider(create: (context) => UpdateDeleteTaskCubit(TaskRepo(APIHelper()))),
        BlocProvider(create: (context) => SettingsCubit()),
        BlocProvider(create: (context) => UserCubit(UserRepo(APIHelper()))),
      ],
       child:BlocBuilder<SettingsCubit,SettingsState>(builder:(context,state){
         return GetMaterialApp(
           debugShowCheckedModeBanner: false,
           translations: TranslationHelper(),
           locale: Locale(SettingsCubit.get(context).currentLang),
           fallbackLocale: const Locale('en'),
           initialRoute: AppRoutes.splash,
           onGenerateRoute: AppRouter.generateRoute,
         );
       })
      // MaterialApp(
      //   debugShowCheckedModeBanner: false,
      //   initialRoute: AppRoutes.splash,
      //   onGenerateRoute: AppRouter.generateRoute,
      // ),
    );
  }
}

