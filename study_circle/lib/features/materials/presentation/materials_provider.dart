import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/study_material.dart';

final materialsProvider = Provider<List<StudyMaterial>>((ref) {
  return const [
    StudyMaterial(
      id: 'mat1',
      title: 'Flutter Clean Architecture Guide',
      subject: 'Mobile Engineering',
      type: 'PDF',
      meta: '2.4 MB',
      description:
          'Comprehensive guide to feature-first folder structure, Riverpod, and GoRouter.',
    ),
    StudyMaterial(
      id: 'mat2',
      title: 'Material 3 Component Walkthrough',
      subject: 'Mobile Engineering',
      type: 'Video',
      meta: '18 min',
      description:
          'Hands-on walkthrough of ColorScheme.fromSeed, NavigationBar, and adaptive theming.',
    ),
    StudyMaterial(
      id: 'mat3',
      title: 'Graph Traversal & Shortest Paths',
      subject: 'Computer Science',
      type: 'Slides',
      meta: '34 slides',
      description:
          'BFS, DFS, Dijkstra, and Bellman-Ford with complexity analysis and examples.',
    ),
    StudyMaterial(
      id: 'mat4',
      title: 'Design Tokens & Typography Scale',
      subject: 'Product Design',
      type: 'PDF',
      meta: '1.8 MB',
      description:
          'How to build consistent spacing, color, and type hierarchies for mobile apps.',
    ),
    StudyMaterial(
      id: 'mat5',
      title: 'Linear Algebra Essentials',
      subject: 'Mathematics',
      type: 'PDF',
      meta: '3.1 MB',
      description:
          'Vectors, matrices, eigenvalues, and their applications in machine learning.',
    ),
  ];
});
