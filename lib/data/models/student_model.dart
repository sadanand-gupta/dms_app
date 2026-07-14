class StudentModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String profileImage;
  final String enrollmentNo;
  final String className;
  final String section;
  final int rollNo;
  final DateTime dateOfBirth;
  final String gender;
  final String bloodGroup;
  final String address;
  final String fatherName;
  final String fatherPhone;
  final String motherName;
  final String motherPhone;
  final String guardianName;
  final String guardianPhone;
  final DateTime admissionDate;
  final String category;
  final String status;
  final double attendancePercentage;
  final double totalFees;
  final double paidFees;
  final double pendingFees;

  const StudentModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.profileImage,
    required this.enrollmentNo,
    required this.className,
    required this.section,
    required this.rollNo,
    required this.dateOfBirth,
    required this.gender,
    required this.bloodGroup,
    required this.address,
    required this.fatherName,
    required this.fatherPhone,
    required this.motherName,
    required this.motherPhone,
    this.guardianName = '',
    this.guardianPhone = '',
    required this.admissionDate,
    required this.category,
    this.status = 'Active',
    this.attendancePercentage = 0.0,
    this.totalFees = 0.0,
    this.paidFees = 0.0,
    this.pendingFees = 0.0,
  });

  String get fullClassName => '$className-$section';

  String get initials {
    final parts = name.split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.substring(0, 2).toUpperCase();
  }

  int get age {
    final now = DateTime.now();
    int age = now.year - dateOfBirth.year;
    if (now.month < dateOfBirth.month ||
        (now.month == dateOfBirth.month && now.day < dateOfBirth.day)) {
      age--;
    }
    return age;
  }

  double get feeCompletionPercentage {
    if (totalFees == 0) return 0;
    return (paidFees / totalFees) * 100;
  }

  StudentModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? profileImage,
    String? enrollmentNo,
    String? className,
    String? section,
    int? rollNo,
    DateTime? dateOfBirth,
    String? gender,
    String? bloodGroup,
    String? address,
    String? fatherName,
    String? fatherPhone,
    String? motherName,
    String? motherPhone,
    String? guardianName,
    String? guardianPhone,
    DateTime? admissionDate,
    String? category,
    String? status,
    double? attendancePercentage,
    double? totalFees,
    double? paidFees,
    double? pendingFees,
  }) {
    return StudentModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      profileImage: profileImage ?? this.profileImage,
      enrollmentNo: enrollmentNo ?? this.enrollmentNo,
      className: className ?? this.className,
      section: section ?? this.section,
      rollNo: rollNo ?? this.rollNo,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      bloodGroup: bloodGroup ?? this.bloodGroup,
      address: address ?? this.address,
      fatherName: fatherName ?? this.fatherName,
      fatherPhone: fatherPhone ?? this.fatherPhone,
      motherName: motherName ?? this.motherName,
      motherPhone: motherPhone ?? this.motherPhone,
      guardianName: guardianName ?? this.guardianName,
      guardianPhone: guardianPhone ?? this.guardianPhone,
      admissionDate: admissionDate ?? this.admissionDate,
      category: category ?? this.category,
      status: status ?? this.status,
      attendancePercentage: attendancePercentage ?? this.attendancePercentage,
      totalFees: totalFees ?? this.totalFees,
      paidFees: paidFees ?? this.paidFees,
      pendingFees: pendingFees ?? this.pendingFees,
    );
  }
}
