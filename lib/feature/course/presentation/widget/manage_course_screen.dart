import 'package:edulearn_mobile/core/theme/app_colors.dart';
import 'package:edulearn_mobile/core/theme/app_style.dart';
import 'package:edulearn_mobile/core/theme/extension.dart';
import 'package:edulearn_mobile/feature/course/domain/entity/status_course.dart';
import 'package:edulearn_mobile/feature/course/presentation/cubit/get_my_course_teacher/get_my_course_teacher_cubit.dart';
import 'package:edulearn_mobile/feature/course/presentation/widget/empty_teacher_course_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/router/app_router.dart';
import 'slidable_item_course.dart';
import 'status_course_widget.dart';

class ManageCourseScreen extends StatefulWidget {
  const ManageCourseScreen({super.key});

  @override
  State<ManageCourseScreen> createState() => _ManageCourseScreenState();
}

class _ManageCourseScreenState extends State<ManageCourseScreen> {
  StatusCourse _selectStatusCourse = StatusCourse.all;

  @override
  void initState() {
    super.initState();
    context.read<GetMyCourseTeacherCubit>().getMyCourseTeacher();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Made by you", style: AppStyle.h1),
          SizedBox(height: context.h(3)),
          Text(
            "Manage your courses and inspire growth.",
            style: AppStyle.caption.copyWith(color: AppColors.textGray),
          ),
          SizedBox(height: context.h(16)),
          //status of course
          StatusCourseWidget(
            selectedLevel: _selectStatusCourse,
            onChanged: (value) {
              setState(() {
                _selectStatusCourse = value;
              });
            },
          ),
          SizedBox(height: context.h(6)),
          //item of course
          Expanded(
            child:
                BlocBuilder<GetMyCourseTeacherCubit, GetMyCourseTeacherState>(
                  builder: (context, state) {
                    if (state is GetMyCourseTeacherLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is GetMyCourseTeacherSuccess) {
                      final courses = state.courses;
                      if (courses.isEmpty) {
                        return const EmptyTeacherCourseList();
                      }
                      return ListView.separated(
                        separatorBuilder: (context, index) =>
                            SizedBox(height: context.h(12)),
                        itemCount: courses.length,
                        itemBuilder: (context, index) {
                          final course = courses[index];
                          return SlidableItemCourseWidget(
                            onEdit: () {
                              Navigator.pushNamed(
                                context,
                                RouterName.editInformationCourse,
                                arguments: course,
                              );
                            },
                            onDelete: () {},
                            courseName: course.title,
                            studentCount: course.countStudent,
                            lessonCount: course.countLesson,
                            price: course.price.toDouble(),
                            status: course.statusCourse,
                            image: course.thumbnail.url,
                          );
                        },
                      );
                    } else if (state is GetMyCourseTeacherFailure) {
                      //Todo IMPROVE ui eRROR
                      return Center(child: Text(state.message));
                    }
                    return const SizedBox.shrink();
                  },
                ),
          ),
        ],
      ),
    );
  }
}
