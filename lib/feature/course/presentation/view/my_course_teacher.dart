import 'package:edulearn_mobile/feature/course/presentation/cubit/get_my_course_teacher/get_my_course_teacher_cubit.dart';
import 'package:edulearn_mobile/feature/course/presentation/widget/empty_teacher_course_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../widget/custom_app_bar_course.dart';
import '../widget/manage_course_screen.dart';

class MyCourseTeacher extends StatelessWidget {
  const MyCourseTeacher({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBarCourse(),
      //todo has data
      // body: const EmptyTeacherCourseList(),
      body: BlocProvider(
        create: (context) => sl<GetMyCourseTeacherCubit>(),
        child: const ManageCourseScreen(),
      ),
      floatingActionButton: FloatingActionButton(
        elevation: 0.8,
        backgroundColor: AppColors.primaryDefault.withAlpha(
          (255 * 0.8).toInt(),
        ),
        shape: const CircleBorder(),
        onPressed: () {
          Navigator.pushNamed(context, RouterName.createCourse);
        },
        child: const Icon(Icons.add, color: AppColors.backGroundWhite),
      ),
    );
  }
}
