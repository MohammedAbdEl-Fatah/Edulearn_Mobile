import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

import '../../../../core/theme/app_colors.dart';
import 'item_coures_widget.dart';

class SlidableItemCourseWidget extends StatelessWidget {
  const SlidableItemCourseWidget({
    super.key,
    required this.onEdit,
    required this.onDelete,
    required this.courseName,
    required this.studentCount,
    required this.lessonCount,
    required this.price,
    required this.status,
    required this.image,
  });
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final String courseName;
  final int studentCount;
  final int lessonCount;
  final double price;
  final String status;
  final String image;

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text("Delete Course"),
          content: Text("Are you sure you want to delete $courseName?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text("Cancel"),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text("Delete", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      onDelete();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Slidable(
      key: const ValueKey('courseName'),
      startActionPane: ActionPane(
        motion: const BehindMotion(),
        extentRatio: 0.25,
        children: [
          SlidableAction(
            onPressed: (_) => onEdit(),
            backgroundColor: AppColors.primaryDefault,
            foregroundColor: Colors.white,
            borderRadius: BorderRadius.circular(12),
            icon: Icons.edit,
            label: 'Edit',
          ),
        ],
      ),

      endActionPane: ActionPane(
        motion: const StretchMotion(),
        extentRatio: 0.25,
        children: [
          SlidableAction(
            onPressed: (_) => _confirmDelete(context),
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            borderRadius: BorderRadius.circular(12),
            icon: Icons.delete,
            label: 'Delete',
          ),
        ],
      ),
      //todo:: when implement domain make pramas
      child: ItemCourseWidget(
        courseName: courseName,
        studentCount: studentCount,
        lessonCount: lessonCount,
        price: price,
        status: status,
        image: image,
      ),
    );
  }
}
