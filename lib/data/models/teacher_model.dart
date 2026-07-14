class TeacherModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String profileImage;
  final String employeeId;
  final String qualification;
  final String specialization;
  final List<String> subjects;
  final List<String> classes;
  final DateTime joiningDate;
  final int experience;
  final String department;
  final String designation;
  final double salary;
  final String status;

  const TeacherModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.profileImage,
    required this.employeeId,
    required this.qualification,
    required this.specialization,
    required this.subjects,
    required this.classes,
    required this.joiningDate,
    required this.experience,
    required this.department,
    required this.designation,
    this.salary = 0.0,
    this.status = 'Active',
  });

  String get initials {
    final parts = name.split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.substring(0, 2).toUpperCase();
  }

  String get subjectsFormatted => subjects.join(', ');

  String get classesFormatted => classes.join(', ');

  TeacherModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? profileImage,
    String? employeeId,
    String? qualification,
    String? specialization,
    List<String>? subjects,
    List<String>? classes,
    DateTime? joiningDate,
    int? experience,
    String? department,
    String? designation,
    double? salary,
    String? status,
  }) {
    return TeacherModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      profileImage: profileImage ?? this.profileImage,
      employeeId: employeeId ?? this.employeeId,
      qualification: qualification ?? this.qualification,
      specialization: specialization ?? this.specialization,
      subjects: subjects ?? this.subjects,
      classes: classes ?? this.classes,
      joiningDate: joiningDate ?? this.joiningDate,
      experience: experience ?? this.experience,
      department: department ?? this.department,
      designation: designation ?? this.designation,
      salary: salary ?? this.salary,
      status: status ?? this.status,
    );
  }
}
