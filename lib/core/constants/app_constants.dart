class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'DMS - Data Management System';
  static const String appNameShort = 'DMS';
  static const String appVersion = '1.0.0';
  static const String appDescription =
      'A comprehensive data management system for schools, colleges, and coaching centers. '
      'Manage students, teachers, attendance, fees, exams, and more.';
  static const String appTagline = 'Simplifying Education Management';

  // Academic Info
  static const String academicYear = '2025-2026';
  static const String currentSession = 'July 2025 - June 2026';
  static const String institutionName = 'Sunrise International Academy';
  static const String institutionAddress =
      '42, Knowledge Park, Sector 62, Noida, Uttar Pradesh - 201301';
  static const String institutionPhone = '+91 120 4567890';
  static const String institutionEmail = 'info@sunriseacademy.edu.in';
  static const String institutionWebsite = 'www.sunriseacademy.edu.in';

  // Classes
  static const List<String> classNames = [
    'Class 9',
    'Class 10',
    'Class 11',
    'Class 12',
  ];

  static const List<String> sections = ['A', 'B'];

  static const List<String> streams = [
    'Science',
    'Commerce',
  ];

  // Subjects
  static const List<String> commonSubjects = [
    'English',
    'Hindi',
    'Mathematics',
    'Science',
    'Social Studies',
  ];

  static const List<String> scienceSubjects = [
    'Physics',
    'Chemistry',
    'Biology',
    'Mathematics',
    'English',
    'Computer Science',
  ];

  static const List<String> commerceSubjects = [
    'Accountancy',
    'Business Studies',
    'Economics',
    'Mathematics',
    'English',
    'Computer Applications',
  ];

  // Days of Week
  static const List<String> weekDays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
  ];

  // Attendance Statuses
  static const List<String> attendanceStatuses = [
    'Present',
    'Absent',
    'Late',
    'Half Day',
  ];

  // Fee Types
  static const List<String> feeTypes = [
    'Tuition Fee',
    'Admission Fee',
    'Exam Fee',
    'Lab Fee',
    'Library Fee',
    'Sports Fee',
    'Transport Fee',
    'Annual Charges',
  ];

  // Payment Methods
  static const List<String> paymentMethods = [
    'Cash',
    'UPI',
    'Net Banking',
    'Cheque',
    'Card',
  ];

  // Exam Types
  static const List<String> examTypes = [
    'Unit Test',
    'Mid Term',
    'Final Exam',
    'Class Test',
    'Practice Test',
  ];

  // Event Types
  static const List<String> eventTypes = [
    'Academic',
    'Cultural',
    'Sports',
  ];

  // Gender Options
  static const List<String> genderOptions = [
    'Male',
    'Female',
    'Other',
  ];

  // Blood Groups
  static const List<String> bloodGroups = [
    'A+',
    'A-',
    'B+',
    'B-',
    'AB+',
    'AB-',
    'O+',
    'O-',
  ];

  // Category
  static const List<String> categories = [
    'General',
    'OBC',
    'SC',
    'ST',
  ];

  // Roles
  static const List<String> userRoles = [
    'admin',
    'teacher',
    'student',
    'parent',
  ];

  // Designations
  static const List<String> teacherDesignations = [
    'Principal',
    'Vice Principal',
    'Head of Department',
    'Senior Teacher',
    'Teacher',
    'Assistant Teacher',
    'Lab Assistant',
  ];

  // Departments
  static const List<String> departments = [
    'Science',
    'Mathematics',
    'English',
    'Hindi',
    'Social Studies',
    'Commerce',
    'Computer Science',
    'Physical Education',
    'Arts',
  ];

  // Announcement Priorities
  static const List<String> announcementPriorities = [
    'Normal',
    'Important',
    'Urgent',
  ];

  // Target Audiences
  static const List<String> targetAudiences = [
    'All',
    'Teachers',
    'Students',
    'Parents',
  ];

  // Periods per day
  static const int periodsPerDay = 8;

  // Period timings
  static const List<Map<String, String>> periodTimings = [
    {'start': '08:00 AM', 'end': '08:45 AM'},
    {'start': '08:45 AM', 'end': '09:30 AM'},
    {'start': '09:30 AM', 'end': '10:15 AM'},
    {'start': '10:30 AM', 'end': '11:15 AM'}, // After break
    {'start': '11:15 AM', 'end': '12:00 PM'},
    {'start': '12:45 PM', 'end': '01:30 PM'}, // After lunch
    {'start': '01:30 PM', 'end': '02:15 PM'},
    {'start': '02:15 PM', 'end': '03:00 PM'},
  ];
}
