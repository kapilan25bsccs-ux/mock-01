class StudentProfile {
  const StudentProfile({
    required this.name,
    required this.studentId,
    required this.email,
    required this.department,
    required this.year,
    required this.bio,
    this.avatarIndex = 0,
  });

  final String name;
  final String studentId;
  final String email;
  final String department;
  final String year;
  final String bio;
  final int avatarIndex;

  StudentProfile copyWith({
    String? name,
    String? studentId,
    String? email,
    String? department,
    String? year,
    String? bio,
    int? avatarIndex,
  }) {
    return StudentProfile(
      name: name ?? this.name,
      studentId: studentId ?? this.studentId,
      email: email ?? this.email,
      department: department ?? this.department,
      year: year ?? this.year,
      bio: bio ?? this.bio,
      avatarIndex: avatarIndex ?? this.avatarIndex,
    );
  }
}
