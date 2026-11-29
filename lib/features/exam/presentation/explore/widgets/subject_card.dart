import 'package:cached_network_image/cached_network_image.dart';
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
        onTap: onTap,
        leading: CachedNetworkImage(
          imageUrl: subject.icon,
          width: 40,
          height: 40,
          placeholder: (_, __) => const SizedBox(width: 40, height: 40),
          errorWidget: (_, __, ___) =>
              const Icon(Icons.image_not_supported_outlined),
        ),
        title: Text(subject.name),
      ),
    );
  }
}
