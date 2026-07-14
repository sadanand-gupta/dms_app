class AnnouncementModel {
  final String id;
  final String title;
  final String message;
  final DateTime date;
  final String postedBy;
  final String targetAudience;
  final String priority;

  const AnnouncementModel({
    required this.id,
    required this.title,
    required this.message,
    required this.date,
    required this.postedBy,
    this.targetAudience = 'All',
    this.priority = 'Normal',
  });

  bool get isUrgent => priority == 'Urgent';
  bool get isImportant => priority == 'Important';
  bool get isNormal => priority == 'Normal';

  AnnouncementModel copyWith({
    String? id,
    String? title,
    String? message,
    DateTime? date,
    String? postedBy,
    String? targetAudience,
    String? priority,
  }) {
    return AnnouncementModel(
      id: id ?? this.id,
      title: title ?? this.title,
      message: message ?? this.message,
      date: date ?? this.date,
      postedBy: postedBy ?? this.postedBy,
      targetAudience: targetAudience ?? this.targetAudience,
      priority: priority ?? this.priority,
    );
  }
}
