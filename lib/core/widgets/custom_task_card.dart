import 'package:flutter/material.dart';
import 'package:todo_app/core/utils/app_colors.dart';
import 'package:todo_app/features/home/cubit/home_cubit.dart';
import 'package:todo_app/features/home/data/models/task_model.dart';
import '../routes/app_routes.dart';
import '../utils/app_fonts.dart';
class CustomTaskCard extends StatelessWidget {
  final TaskModel task;

  const CustomTaskCard({super.key,
    required this.task
  });

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: (){
        Navigator.pushNamed(context, AppRoutes.editTask,
            arguments: task ).then((value){
              HomeCubit.get(context).getHomeData();
        });
      },
      child:Container(
      margin: EdgeInsets.only(bottom: screenWidth * 0.04),
      padding: EdgeInsets.all(screenWidth* 0.04), 
      decoration: BoxDecoration(
        color: AppColors.task ,
        borderRadius: BorderRadius.circular(screenWidth * 0.04),
        boxShadow: [
          BoxShadow(
            color:Colors.black.withOpacity(0.08),
            blurRadius : screenWidth*0.02,
            offset: Offset(0, screenWidth* 0.01),
          )
        ]
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                  child: Text(task.title??'no Title ',
                      style: AppFonts.taskTitleFont(context).copyWith(
                        color: Color(0xff6E6A7C)
                
              ))),
              Text(task.createdAt??'no date',
                style: AppFonts.taskTitleFont(context).copyWith(
                  color: Color(0xff6E6A7C),
                ),
              ),
            ],
          ),
          SizedBox(height: screenWidth * 0.02),
          Text(
            task.description??'no description',
            style: AppFonts.descriptionFont(context).copyWith(
              fontSize: screenWidth * 0.035,
              color:Color(0xff24252C) ,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    ),
    );

  }
}
