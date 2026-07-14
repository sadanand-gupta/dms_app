class ClassModel {
  final String id;
  final String className;
  final String section;
  final String classTeacher;
  final int totalStudents;
  final List<String> subjects;
  final String roomNo;

  const ClassModel({
    required this.id,
    required this.className,
    required this.section,
    required this.classTeacher,
    required this.totalStudents,
    required this.subjects,
    required this.roomNo,
  });

  String get fullClassName => '$className-$section';

  ClassModel copyWith({
    String? id,
    String? className,
    String? section,
    String? classTeacher,
    int? totalStudents,
    List<String>? subjects,
    String? roomNo,
  }) {
    return ClassModel(
      id: id ?? this.id,
      className: className ?? this.className,
      section: section ?? this.section,
      classTeacher: classTeacher ?? this.classTeacher,
      totalStudents: totalStudents ?? this.totalStudents,
      subjects: subjects ?? this.subjects,
      roomNo: roomNo ?? this.roomNo,
    );
  }
}
