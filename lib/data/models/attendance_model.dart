class AttendanceModel {
  final String id;
  final String studentId;
  final String studentName;
  final DateTime date;
  final String status;
  final String markedBy;
  final String remarks;

  const AttendanceModel({
    required this.id,
    required this.studentId,
    required this.studentName,
    required this.date,
    required this.status,
    required this.markedBy,
    this.remarks = '',
  });

  bool get isPresent => status == 'Present';
  bool get isAbsent => status == 'Absent';
  bool get isLate => status == 'Late';
  bool get isHalfDay => status == 'Half Day';

  AttendanceModel copyWith({
    String? id,
    String? studentId,
    String? studentName,
    DateTime? date,
    String? status,
    String? markedBy,
    String? remarks,
  }) {
    return AttendanceModel(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      studentName: studentName ?? this.studentName,
      date: date ?? this.date,
      status: status ?? this.status,
      markedBy: markedBy ?? this.markedBy,
      remarks: remarks ?? this.remarks,
    );
  }
}
