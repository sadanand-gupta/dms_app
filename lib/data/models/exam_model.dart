class StudentResult {
  final String studentId;
  final String studentName;
  final double marksObtained;
  final String grade;
  final int rank;

  const StudentResult({
    required this.studentId,
    required this.studentName,
    required this.marksObtained,
    required this.grade,
    required this.rank,
  });

  StudentResult copyWith({
    String? studentId,
    String? studentName,
    double? marksObtained,
    String? grade,
    int? rank,
  }) {
    return StudentResult(
      studentId: studentId ?? this.studentId,
      studentName: studentName ?? this.studentName,
      marksObtained: marksObtained ?? this.marksObtained,
      grade: grade ?? this.grade,
      rank: rank ?? this.rank,
    );
  }
}

class ExamModel {
  final String id;
  final String examName;
  final String examType;
  final String className;
  final String subject;
  final DateTime date;
  final double totalMarks;
  final List<StudentResult> results;

  const ExamModel({
    required this.id,
    required this.examName,
    required this.examType,
    required this.className,
    required this.subject,
    required this.date,
    required this.totalMarks,
    this.results = const [],
  });

  double get averageMarks {
    if (results.isEmpty) return 0;
    final total = results.fold<double>(0, (sum, r) => sum + r.marksObtained);
    return total / results.length;
  }

  double get highestMarks {
    if (results.isEmpty) return 0;
    return results.map((r) => r.marksObtained).reduce((a, b) => a > b ? a : b);
  }

  double get lowestMarks {
    if (results.isEmpty) return 0;
    return results.map((r) => r.marksObtained).reduce((a, b) => a < b ? a : b);
  }

  double get passPercentage {
    if (results.isEmpty) return 0;
    final passCount =
        results.where((r) => r.marksObtained >= (totalMarks * 0.33)).length;
    return (passCount / results.length) * 100;
  }

  ExamModel copyWith({
    String? id,
    String? examName,
    String? examType,
    String? className,
    String? subject,
    DateTime? date,
    double? totalMarks,
    List<StudentResult>? results,
  }) {
    return ExamModel(
      id: id ?? this.id,
      examName: examName ?? this.examName,
      examType: examType ?? this.examType,
      className: className ?? this.className,
      subject: subject ?? this.subject,
      date: date ?? this.date,
      totalMarks: totalMarks ?? this.totalMarks,
      results: results ?? this.results,
    );
  }
}
