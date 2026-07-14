import 'package:flutter/material.dart';
import '../../features/auth/screens/splash_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/role_selection_screen.dart';
import '../../features/auth/screens/forgot_password_screen.dart';
import '../../features/auth/screens/otp_login_screen.dart';
import '../../features/fees/screens/fee_list_screen.dart';
import '../../features/fees/screens/fee_detail_screen.dart';
import '../../features/fees/screens/collect_fee_screen.dart';
import '../../data/models/fee_model.dart';
import '../../features/attendance/screens/attendance_list_screen.dart';
import '../../features/attendance/screens/mark_attendance_screen.dart';
import '../../features/attendance/screens/attendance_report_screen.dart';
import '../../features/dashboard/admin/admin_dashboard_screen.dart';
import '../../features/students/screens/student_list_screen.dart';
import '../../features/students/screens/student_detail_screen.dart';
import '../../features/students/screens/add_student_screen.dart';
import '../../data/models/student_model.dart';
import '../../data/models/teacher_model.dart';
import '../../data/models/exam_model.dart';
import '../../data/models/event_model.dart';
import '../../features/dashboard/teacher/teacher_dashboard_screen.dart';
import '../../features/dashboard/student/student_dashboard_screen.dart';
import '../../features/dashboard/parent/parent_dashboard_screen.dart';
import '../../features/teachers/screens/teacher_list_screen.dart';
import '../../features/teachers/screens/teacher_detail_screen.dart';
import '../../features/exams/screens/exam_list_screen.dart';
import '../../features/exams/screens/exam_detail_screen.dart';
import '../../features/timetable/screens/timetable_screen.dart';
import '../../features/events/screens/event_list_screen.dart';
import '../../features/events/screens/event_detail_screen.dart';
import '../../features/communication/screens/announcement_list_screen.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../features/settings/screens/settings_screen.dart';

class AppRoutes {
  AppRoutes._();

  // Auth & Onboarding
  static const String splash = '/';
  static const String login = '/login';
  static const String roleSelection = '/role-selection';
  static const String forgotPassword = '/forgot-password';
  static const String otpLogin = '/otp-login';

  // Dashboards
  static const String adminDashboard = '/admin-dashboard';
  static const String teacherDashboard = '/teacher-dashboard';
  static const String studentDashboard = '/student-dashboard';
  static const String parentDashboard = '/parent-dashboard';

  // Students
  static const String studentList = '/students';
  static const String studentDetail = '/students/detail';
  static const String addStudent = '/students/add';

  // Attendance
  static const String attendanceList = '/attendance';
  static const String markAttendance = '/attendance/mark';
  static const String attendanceReport = '/attendance/report';

  // Fees
  static const String feeList = '/fees';
  static const String feeDetail = '/fees/detail';
  static const String collectFee = '/fees/collect';

  // Exams
  static const String examList = '/exams';
  static const String examDetail = '/exams/detail';
  static const String enterMarks = '/exams/enter-marks';

  // Timetable
  static const String timetableView = '/timetable';

  // Events
  static const String eventList = '/events';
  static const String eventDetail = '/events/detail';

  // Announcements
  static const String announcementList = '/announcements';

  // Teachers
  static const String teacherList = '/teachers';
  static const String teacherDetail = '/teachers/detail';

  // Profile & Settings
  static const String profile = '/profile';
  static const String settings = '/settings';

  static Route<dynamic> onGenerateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case splash:
        return _buildRoute(
          routeSettings,
          const SplashScreen(),
        );
      case login:
        return _buildRoute(
          routeSettings,
          const LoginScreen(),
        );
      case roleSelection:
        return _buildRoute(
          routeSettings,
          const RoleSelectionScreen(),
        );
      case forgotPassword:
        return _buildRoute(
          routeSettings,
          const ForgotPasswordScreen(),
        );
      case otpLogin:
        return _buildRoute(
          routeSettings,
          const OtpLoginScreen(),
        );
      case adminDashboard:
        return _buildRoute(
          routeSettings,
          const AdminDashboardScreen(),
        );
      case teacherDashboard:
        return _buildRoute(
          routeSettings,
          const TeacherDashboardScreen(),
        );
      case studentDashboard:
        return _buildRoute(
          routeSettings,
          const StudentDashboardScreen(),
        );
      case parentDashboard:
        return _buildRoute(
          routeSettings,
          const ParentDashboardScreen(),
        );
      case studentList:
        return _buildRoute(
          routeSettings,
          const StudentListScreen(),
        );
      case studentDetail:
        final student = routeSettings.arguments as StudentModel;
        return _buildRoute(
          routeSettings,
          StudentDetailScreen(student: student),
        );
      case addStudent:
        return _buildRoute(
          routeSettings,
          const AddStudentScreen(),
        );
      case attendanceList:
        return _buildRoute(
          routeSettings,
          const AttendanceListScreen(),
        );
      case markAttendance:
        return _buildRoute(
          routeSettings,
          const MarkAttendanceScreen(),
        );
      case attendanceReport:
        return _buildRoute(
          routeSettings,
          const AttendanceReportScreen(),
        );
      case feeList:
        return _buildRoute(
          routeSettings,
          const FeeListScreen(),
        );
      case feeDetail:
        final fee = routeSettings.arguments as FeeModel;
        return _buildRoute(
          routeSettings,
          FeeDetailScreen(fee: fee),
        );
      case collectFee:
        return _buildRoute(
          routeSettings,
          const CollectFeeScreen(),
        );
      case examList:
        return _buildRoute(
          routeSettings,
          const ExamListScreen(),
        );
      case examDetail:
        final exam = routeSettings.arguments as ExamModel;
        return _buildRoute(
          routeSettings,
          ExamDetailScreen(exam: exam),
        );
      case enterMarks:
        return _buildRoute(
          routeSettings,
          const _PlaceholderScreen(title: 'Enter Marks'),
        );
      case timetableView:
        return _buildRoute(
          routeSettings,
          const TimetableScreen(),
        );
      case eventList:
        return _buildRoute(
          routeSettings,
          const EventListScreen(),
        );
      case eventDetail:
        final event = routeSettings.arguments as EventModel;
        return _buildRoute(
          routeSettings,
          EventDetailScreen(event: event),
        );
      case announcementList:
        return _buildRoute(
          routeSettings,
          const AnnouncementListScreen(),
        );
      case teacherList:
        return _buildRoute(
          routeSettings,
          const TeacherListScreen(),
        );
      case teacherDetail:
        final teacher = routeSettings.arguments as TeacherModel;
        return _buildRoute(
          routeSettings,
          TeacherDetailScreen(teacher: teacher),
        );
      case profile:
        return _buildRoute(
          routeSettings,
          const ProfileScreen(),
        );
      case settings:
        return _buildRoute(
          routeSettings,
          const SettingsScreen(),
        );
      default:
        return _buildRoute(
          routeSettings,
          const _PlaceholderScreen(title: 'Page Not Found'),
        );
    }
  }

  static MaterialPageRoute<dynamic> _buildRoute(
    RouteSettings settings,
    Widget page,
  ) {
    return MaterialPageRoute(
      builder: (_) => page,
      settings: settings,
    );
  }
}

/// Temporary placeholder screen used until actual screen implementations
/// are provided by other agents/modules. Shows the route title with a
/// centered message.
class _PlaceholderScreen extends StatelessWidget {
  final String title;

  const _PlaceholderScreen({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.construction_rounded,
              size: 64,
              color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.4),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'This screen will be implemented soon.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
