import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/presentation/auth_provider.dart';
import '../domain/student_profile.dart';

class ProfileNotifier extends Notifier<StudentProfile> {
  @override
  StudentProfile build() {
    final authUser = ref.watch(authProvider).user;
    return StudentProfile(
      name: authUser?.name ?? 'Alex Rivera',
      studentId: authUser?.studentId ?? 'STU-202601',
      email: authUser?.email ?? 'alex.rivera@university.edu',
      department: 'Computer Science',
      year: '3rd Year',
      bio: 'Passionate about mobile engineering, algorithms, and peer study.',
    );
  }

  void updateProfile({
    required String name,
    required String department,
    required String year,
    required String bio,
  }) {
    state = state.copyWith(
      name: name.trim(),
      department: department.trim(),
      year: year.trim(),
      bio: bio.trim(),
    );
  }

  void cycleAvatar() {
    state = state.copyWith(avatarIndex: (state.avatarIndex + 1) % 4);
  }
}

final profileProvider = NotifierProvider<ProfileNotifier, StudentProfile>(
  ProfileNotifier.new,
);
