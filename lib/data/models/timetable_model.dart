class PeriodModel {
  final int periodNo;
  final String subject;
  final String teacher;
  final String startTime;
  final String endTime;
  final String roomNo;

  const PeriodModel({
    required this.periodNo,
    required this.subject,
    required this.teacher,
    required this.startTime,
    required this.endTime,
    required this.roomNo,
  });

  String get duration => '$startTime - $endTime';

  PeriodModel copyWith({
    int? periodNo,
    String? subject,
    String? teacher,
    String? startTime,
    String? endTime,
    String? roomNo,
  }) {
    return PeriodModel(
      periodNo: periodNo ?? this.periodNo,
      subject: subject ?? this.subject,
      teacher: teacher ?? this.teacher,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      roomNo: roomNo ?? this.roomNo,
    );
  }
}

class TimetableModel {
  final String id;
  final String className;
  final String section;
  final String day;
  final List<PeriodModel> periods;

  const TimetableModel({
    required this.id,
    required this.className,
    required this.section,
    required this.day,
    required this.periods,
  });

  String get fullClassName => '$className-$section';

  TimetableModel copyWith({
    String? id,
    String? className,
    String? section,
    String? day,
    List<PeriodModel>? periods,
  }) {
    return TimetableModel(
      id: id ?? this.id,
      className: className ?? this.className,
      section: section ?? this.section,
      day: day ?? this.day,
      periods: periods ?? this.periods,
    );
  }
}
