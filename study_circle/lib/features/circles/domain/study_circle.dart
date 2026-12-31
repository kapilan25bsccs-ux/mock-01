import 'circle_member.dart';

class StudyCircle {
  const StudyCircle({
    required this.id,
    required this.name,
    required this.subject,
    required this.memberCount,
    required this.nextSession,
    required this.availability,
    required this.description,
    this.members = const [],
    this.isJoined = false,
  });

  final String id;
  final String name;
  final String subject;
  final int memberCount;
  final String nextSession;
  final String availability;
  final String description;
  final List<CircleMember> members;
  final bool isJoined;

  StudyCircle copyWith({
    String? id,
    String? name,
    String? subject,
    int? memberCount,
    String? nextSession,
    String? availability,
    String? description,
    List<CircleMember>? members,
    bool? isJoined,
  }) {
    return StudyCircle(
      id: id ?? this.id,
      name: name ?? this.name,
      subject: subject ?? this.subject,
      memberCount: memberCount ?? this.memberCount,
      nextSession: nextSession ?? this.nextSession,
      availability: availability ?? this.availability,
      description: description ?? this.description,
      members: members ?? this.members,
      isJoined: isJoined ?? this.isJoined,
    );
  }
}
