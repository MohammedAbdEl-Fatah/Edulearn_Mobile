import 'package:edulearn_mobile/core/theme/app_colors.dart';
import 'package:edulearn_mobile/core/theme/app_style.dart';
import 'package:edulearn_mobile/core/theme/extension.dart';
import 'package:edulearn_mobile/feature/course/domain/entity/status_course.dart';
import 'package:flutter/material.dart';

import 'status_course_widget.dart';

class ManageCourseScreen extends StatefulWidget {
  const ManageCourseScreen({super.key});

  @override
  State<ManageCourseScreen> createState() => _ManageCourseScreenState();
}

class _ManageCourseScreenState extends State<ManageCourseScreen> {
  StatusCourse _selectStatusCourse = StatusCourse.all;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(horizontal: 22, vertical: 20),
      child: Column(
        crossAxisAlignment: .start,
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
          //item of course
        ],
      ),
    );
  }
}
