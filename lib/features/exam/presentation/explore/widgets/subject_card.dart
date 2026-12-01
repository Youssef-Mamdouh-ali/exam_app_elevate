import 'package:cached_network_image/cached_network_image.dart';
import 'package:exam_app_elevate/core/constants/app_colors.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/subject_entity.dart';
import 'package:flutter/material.dart';

class SubjectCard extends StatelessWidget {
  final SubjectEntity subject;
  final VoidCallback onTap;

  const SubjectCard({super.key, required this.subject, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: EdgeInsets.all(12),
        onTap: onTap,
        leading: CachedNetworkImage(
          imageUrl: subject.icon,
          width: 48,
          height: 48,
          placeholder: (_, _) => const SizedBox(width: 48, height: 48),
          errorWidget: (_, _, _) => const Icon(
            Icons.image_not_supported_outlined,
            color: AppColors.error,
          ),
        ),
        title: Text(subject.name),
      ),
    );
  }
}
