import 'package:edulearn_mobile/core/theme/app_colors.dart';
import 'package:edulearn_mobile/core/theme/app_images.dart';
import 'package:edulearn_mobile/core/theme/app_style.dart';
import 'package:edulearn_mobile/core/theme/extension.dart';
import 'package:edulearn_mobile/feature/course/domain/entity/status_course.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

import 'item_coures_widget.dart';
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
          SizedBox(height: context.h(6)),
          //item of course
          SlidableItemCourseWidget(
            onEdit: () {},
            onDelete: () {},
            courseName: "Name of Course",
            studentCount: 123,
            lessonCount: 1321,
            price: 31,
            status: StatusCourse.published.name,
            image: 'https://cdn-icons-png.flaticon.com/512/2333/2333536.png',
          ),
        ],
      ),
    );
  }
}
