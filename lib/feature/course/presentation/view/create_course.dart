import 'dart:io';

import 'package:edulearn_mobile/core/di/injection_container.dart';
import 'package:edulearn_mobile/core/theme/app_style.dart';
import 'package:edulearn_mobile/core/widgets/custom_text_form_field.dart';
import 'package:edulearn_mobile/feature/course/domain/entity/course_level.dart';
import 'package:edulearn_mobile/feature/course/domain/params/create_course_params.dart';
import 'package:edulearn_mobile/feature/course/domain/validation/create_course_validation.dart';
import 'package:edulearn_mobile/feature/course/presentation/cubit/create_course/create_course_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/extension.dart';
import '../../../../core/widgets/button.dart';

class CreateCourse extends StatefulWidget {
  const CreateCourse({super.key});

  @override
  State<CreateCourse> createState() => _CreateCourseState();
}

class _CreateCourseState extends State<CreateCourse> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameCourseController = TextEditingController();
  final TextEditingController _descriptionCourseController =
      TextEditingController();
  final TextEditingController _priceCourseController = TextEditingController();
  final TextEditingController _discountCourseController =
      TextEditingController();
  final TextEditingController _dateDiscountFromController =
      TextEditingController();
  final TextEditingController _dateDiscountToController =
      TextEditingController();
  File? _thumbnailImage;
  final ImagePicker _imagePicker = ImagePicker();
  CourseLevel? _selectedLevel;

  Future<void> _pickImage() async {
    final XFile? image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
    );
    if (image != null) {
      setState(() {
        _thumbnailImage = File(image.path);
      });
    }
  }

  Future<void> _selectDate({
    required TextEditingController controller,
    DateTime? firstDate,
  }) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: firstDate ?? DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        controller.text = picked.toIso8601String().split('T')[0];
      });
    }
  }

  void _submitForm(BuildContext context) {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedLevel == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a course level')),
      );
      return;
    }

    if (_thumbnailImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a thumbnail')),
      );
      return;
    }

    context.read<CreateCourseCubit>().createCourse(
      params: CreateCourseParams(
        title: _nameCourseController.text,
        description: _descriptionCourseController.text,
        price: num.parse(_priceCourseController.text),
        discount: num.parse(_discountCourseController.text),
        category: _selectedLevel!,
        dateDiscountFrom: _dateDiscountFromController.text.isEmpty
            ? null
            : _dateDiscountFromController.text,
        dateDiscountTo: _dateDiscountToController.text.isEmpty
            ? null
            : _dateDiscountToController.text,
        thumbnail: _thumbnailImage!,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<CreateCourseCubit>(),
      child: Builder(
        builder: (context) {
          return BlocConsumer<CreateCourseCubit, CreateCourseState>(
            listener: (context, state) {
              if (state is CreateCourseSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Course created successfully')),
                );
                Navigator.pop(context);
              } else if (state is CreateCourseFailure) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
            builder: (context, state) {
              return Scaffold(
                appBar: AppBar(
                  leadingWidth: MediaQuery.of(context).size.width * 0.075,
                  title: const Text('Create Course', style: AppStyle.h3Bold),
                ),
                body: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 20,
                  ),
                  child: SingleChildScrollView(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Start with the essentials. You can add sessions after creating your course.",
                            style: AppStyle.caption.copyWith(
                              color: AppColors.textGray,
                            ),
                          ),
                          SizedBox(height: context.h(20)),
                          CustomTextFormField(
                            hintText: "Enter course title",
                            header: "Course Title",
                            controller: _nameCourseController,
                            isObscure: false,
                            validator: CreateCourseValidation.validateTitle,
                          ),
                          SizedBox(height: context.h(10)),
                          CustomTextFormField(
                            hintText: "Enter description",
                            header: "Description",
                            controller: _descriptionCourseController,
                            isObscure: false,
                            validator:
                                CreateCourseValidation.validateDescription,
                          ),
                          SizedBox(height: context.h(10)),
                          GestureDetector(
                            onTap: _pickImage,
                            child: Container(
                              height: context.h(150),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: AppColors.textGray.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: AppColors.backGround),
                              ),
                              child: _thumbnailImage != null
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image.file(
                                        _thumbnailImage!,
                                        fit: BoxFit.cover,
                                      ),
                                    )
                                  : Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        const Icon(
                                          Icons.add_photo_alternate,
                                          size: 48,
                                          color: AppColors.textGray,
                                        ),
                                        SizedBox(height: context.h(8)),
                                        Text(
                                          'Tap to select thumbnail',
                                          style: AppStyle.caption.copyWith(
                                            color: AppColors.textGray,
                                          ),
                                        ),
                                      ],
                                    ),
                            ),
                          ),
                          SizedBox(height: context.h(10)),
                          const Text(
                            'Course Level',
                            style: AppStyle.bodySemiBold,
                          ),
                          SizedBox(height: context.h(8)),
                          Wrap(
                            spacing: 10,
                            children: CourseLevel.values.map((level) {
                              final isSelected = _selectedLevel == level;
                              return InkWell(
                                onTap: () {
                                  setState(() {
                                    _selectedLevel = level;
                                  });
                                },
                                borderRadius: BorderRadius.circular(20),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? AppColors.primaryDefault
                                        : AppColors.textGray.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: isSelected
                                          ? AppColors.primaryDefault
                                          : AppColors.backGround,
                                    ),
                                  ),
                                  child: Text(
                                    level.displayName,
                                    style: AppStyle.body.copyWith(
                                      color: isSelected
                                          ? Colors.white
                                          : AppColors.textGray,
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                          SizedBox(height: context.h(10)),
                          CustomTextFormField(
                            hintText: "Enter price",
                            header: "Price",
                            controller: _priceCourseController,
                            isObscure: false,
                            validator: CreateCourseValidation.validatePrice,
                          ),
                          SizedBox(height: context.h(10)),
                          CustomTextFormField(
                            hintText: "Enter discount",
                            header: "Discount (%)",
                            controller: _discountCourseController,
                            isObscure: false,
                            validator: CreateCourseValidation.validateDiscount,
                          ),
                          SizedBox(height: context.h(10)),
                          Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => _selectDate(
                                    controller: _dateDiscountFromController,
                                  ),
                                  child: AbsorbPointer(
                                    child: CustomTextFormField(
                                      hintText: "Select discount start date",
                                      header: "Discount Start Date",
                                      controller: _dateDiscountFromController,
                                      isObscure: false,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: context.w(10)),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => _selectDate(
                                    controller: _dateDiscountToController,
                                    firstDate:
                                        _dateDiscountFromController
                                            .text
                                            .isNotEmpty
                                        ? DateTime.parse(
                                            _dateDiscountFromController.text,
                                          )
                                        : null,
                                  ),
                                  child: AbsorbPointer(
                                    child: CustomTextFormField(
                                      hintText: "Select discount end date",
                                      header: "Discount End Date",
                                      controller: _dateDiscountToController,
                                      isObscure: false,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: context.h(60)),
                          Button(
                            title: state is CreateCourseLoading
                                ? 'Creating...'
                                : 'Create Course',
                            onPressed: state is CreateCourseLoading
                                ? null
                                : () => _submitForm(context),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
