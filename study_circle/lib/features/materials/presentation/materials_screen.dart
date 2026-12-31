import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../subjects/presentation/subjects_provider.dart';
import '../domain/study_material.dart';
import 'materials_provider.dart';

class MaterialsScreen extends ConsumerWidget {
  const MaterialsScreen({super.key});

  IconData _iconForType(String type) {
    switch (type) {
      case 'Video':
        return Icons.play_circle_outline_rounded;
      case 'Slides':
        return Icons.slideshow_outlined;
      default:
        return Icons.picture_as_pdf_outlined;
    }
  }

  void _showMaterialPreview(BuildContext context, StudyMaterial material) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(material.title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${material.subject} • ${material.type} (${material.meta})',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
            const Divider(height: 20),
            Text(material.description),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final materials = ref.watch(materialsProvider);
    final subjects = ref.watch(subjectsProvider);
    final theme = Theme.of(context);

    final grouped = <String, List<StudyMaterial>>{};
    for (final item in materials) {
      grouped.putIfAbsent(item.subject, () => []).add(item);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Study Materials'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        children: grouped.entries.map((entry) {
          final subjectMeta =
              subjects.where((s) => s.name == entry.key).firstOrNull;
          final accentColor = subjectMeta?.color ?? theme.colorScheme.primary;
          final subjectIcon = subjectMeta?.icon ?? Icons.folder_outlined;

          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: ExpansionTile(
                initiallyExpanded: true,
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(subjectIcon, color: accentColor),
                ),
                title: Text(
                  entry.key,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                subtitle: Text('${entry.value.length} materials'),
                children: entry.value.map((material) {
                  return ListTile(
                    leading: Icon(_iconForType(material.type)),
                    title: Text(material.title),
                    subtitle: Text('${material.type} • ${material.meta}'),
                    trailing: const Icon(Icons.open_in_new, size: 18),
                    onTap: () => _showMaterialPreview(context, material),
                  );
                }).toList(),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
