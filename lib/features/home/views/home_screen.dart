import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:todo_app/core/utils/app_assets.dart';
import 'package:todo_app/core/utils/app_colors.dart';
import 'package:todo_app/core/routes/app_routes.dart';
import 'package:todo_app/core/widgets/custom_profile_header.dart';
import 'package:todo_app/core/widgets/custom_task_card.dart';
import '../../../core/translation/translation_keys.dart';
import '../../../core/widgets/custom_counter_title.dart';
import '../../../core/widgets/custom_floating_button.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import 'empty_home.dart';

class TaskyHome extends StatelessWidget {
  const TaskyHome({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: BlocBuilder<HomeCubit, HomeStates>(
        builder: (context, state) {
          if (state is HomeLoadingState) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is HomeErrorState) {
            return Center(child: Text(state.error));
          } else if (state is HomeSuccessState) {
            return Padding(
              padding: EdgeInsets.only(
                top: screenHeight * 0.06,
                left: screenWidth * 0.05,
                right: screenWidth * 0.05,
              ),
              child: Column(
                children: [
                  // Dynamic Profile Header (Data from UserModel)
                  CustomProfileHeader(
                    title: TranslationKeys.hello.tr,
                    subtitle: state.user.username ?? 'User',
                    onImageTap: () {
                      Navigator.pushNamed(context, AppRoutes.profile);
                    },
                  ),
                  SizedBox(height: screenHeight * 0.06),
                  Row(
                    children: [
                      CounterWithTitle(
                        count: state.tasks.length.toString(), // Dynamic Count
                        title: TranslationKeys.tasks.tr,
                      ),
                    ],
                  ),
                  SizedBox(height: screenHeight * 0.03),

                  // Conditional Rendering for Tasks
                  Expanded(
                    child: state.tasks.isEmpty
                        ? const EmptyHome()
                        : ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: state.tasks.length,
                      itemBuilder: (context, index) =>
                          CustomTaskCard(task: state.tasks[index]),
                    ),
                  ),
                ],
              ),
            );
          }
          return const SizedBox(); // For Initial State
        },
      ),
      floatingActionButton: CustomFAB(
        icon: AppAssets.paperPlusIcon,
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.addTask).then((value){
            HomeCubit.get(context).getHomeData();
          });
        },
      ),
    );
  }
}

















// import 'package:flutter/material.dart';
// import 'package:todo_app/core/network/api_helper.dart';
// import 'package:todo_app/features/auth/data/models/user_model.dart';
// import 'package:todo_app/features/home/data/models/task_model.dart';
// import 'package:todo_app/features/home/views/empty_home.dart';
// import '../../../core/routes/app_routes.dart';
// import '../../../core/utils/app_assets.dart';
// import '../../../core/utils/app_colors.dart';
// import '../../../core/widgets/custom_counter_title.dart';
// import '../../../core/widgets/custom_floating_button.dart';
// import '../../../core/widgets/custom_profile_header.dart';
// import '../../../core/widgets/custom_task_card.dart';
// class TaskyHome extends StatefulWidget {
//   const TaskyHome({super.key});
//
//   @override
//   State<TaskyHome> createState() => _TaskyHomeState();
// }
//
// class _TaskyHomeState extends State<TaskyHome> {
//   List<TaskModel> tasks = [];
//   bool _isLoading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     _fetchTasks();
//   }
//
//   void _fetchTasks() async {
//     result.fold(
//           (error) {
//         setState(() => _isLoading = false);
//         ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text(error)));
//       },
//           (tasksList) {
//         setState(() {
//           tasks = tasksList;
//           _isLoading = false;
//         });
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final double screenWidth = MediaQuery
//         .of(context)
//         .size
//         .width;
//     final double screenHeight = MediaQuery
//         .of(context)
//         .size
//         .height;
//     return Scaffold(
//       backgroundColor: AppColors.scaffoldBg,
//       body: Padding(
//         padding: EdgeInsets.only(top: screenHeight * 0.06,
//           left: screenWidth * 0.05,
//           right: screenWidth * 0.05,),
//         child: Column(
//           children: [
//             CustomProfileHeader(title: 'Hello !',
//               subtitle: 'Mariam',
//               onImageTap: () {
//                 Navigator.pushReplacementNamed(context, AppRoutes.profile);
//               },
//             ),
//             SizedBox(height: screenHeight * 0.06),
//             Row(
//               children: [
//                 CounterWithTitle(count: '4', title: 'Tasks',),
//               ],
//             ),
//             SizedBox(height: screenHeight * 0.03),
//             _isLoading? Center(child: CircularProgressIndicator()):tasks.isEmpty?EmptyHome():
//             ListView.builder(itemCount: tasks.length,
//                 itemBuilder: (context,index) => CustomTaskCard(task: tasks[index]))
//             // CustomTaskCard(title: 'My First Task',
//             //   description: 'Improve my English skills \n by trying to speek',
//             //   date: "11/03/2025 \n 05:00 PM ",
//             //
//             // ),
//             // CustomTaskCard(title: 'My First Task',
//             //   description: 'Improve my English skills \n by trying to speek',
//             //   date: "11/03/2025 \n 05:00 PM ",
//             //
//             // ),
//             // CustomTaskCard(title: 'My First Task',
//             //   description: 'Improve my English skills \n by trying to speek',
//             //   date: "11/03/2025 \n 05:00 PM ",
//             //
//             // ),
//             // CustomTaskCard(title: 'My First Task',
//             //   description: 'Improve my English skills \n by trying to speek',
//             //   date: "11/03/2025 \n 05:00 PM ",
//             //
//             // )
//
//           ],
//         ),
//       ),
//       floatingActionButton: CustomFAB(icon: AppAssets.paperPlusIcon,
//         onPressed: () {
//           Navigator.pushNamed(context, AppRoutes.addTask);
//         },),
//     );
//   }
//
// }