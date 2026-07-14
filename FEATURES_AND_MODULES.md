# DMS — Data Management System for Educational Institutions

## Product Vision

A professional, all-in-one data management platform for **Schools, Colleges, Tuition Centers, and Coaching Institutes**. Designed to digitize every operational workflow — from student enrollment to fee collection, attendance tracking to performance analytics — so institutions can go paperless and data-driven from day one.

**Tech Stack:** Flutter (cross-platform — Android, iOS, Web, Windows, macOS, Linux)
**Current Phase:** Hardcoded/UI-first → later integrate APIs and database

---

## Target Customers

| Segment | Pain Points We Solve |
|---|---|
| Schools (K-12) | Manual attendance, scattered records, parent communication gaps |
| Colleges / Universities | Large-scale student data, department management, exam scheduling |
| Tuition Centers | Batch management, fee tracking, student progress reports |
| Coaching Institutes (IIT/NEET/UPSC) | Test series management, rank tracking, batch transfers |
| Skill Training Centers | Course-based enrollment, certification tracking |

---

## Module Breakdown

### MODULE 1: Authentication & Role Management

| Feature | Description |
|---|---|
| Multi-role login | Admin, Teacher, Student, Parent, Accountant, Receptionist |
| OTP-based login | Mobile number + OTP verification |
| Email/password login | Traditional authentication |
| Biometric login | Fingerprint / Face ID support (mobile) |
| Role-based access control | Each role sees only relevant screens and data |
| Session management | Auto-logout, remember me, active device list |
| Password reset | Email and SMS-based recovery |
| First-time onboarding | Guided setup wizard for new institutions |

---

### MODULE 2: Institution Profile & Setup

| Feature | Description |
|---|---|
| Institution profile | Name, logo, address, contact, website, affiliation board |
| Branch management | Multi-branch support with separate data per branch |
| Academic year setup | Define sessions (e.g., 2024-25), terms, semesters |
| Class/Standard setup | Define classes, sections, streams (Science/Commerce/Arts) |
| Subject management | Map subjects to classes, assign credits/hours |
| Department management | For colleges — CSE, ECE, Mechanical, etc. |
| Room/Hall management | Classrooms, labs, auditoriums with capacity |
| Time slot configuration | Define periods, break times, assembly slots |
| Holiday calendar | Public holidays, institution-specific holidays |
| Shift management | Morning/afternoon/evening batches |

---

### MODULE 3: Student Management (Core)

| Feature | Description |
|---|---|
| Student registration | Full profile — name, DOB, gender, blood group, photo |
| Admission workflow | Inquiry → Application → Document verification → Admission |
| Enrollment number | Auto-generated unique ID per student |
| Parent/Guardian details | Father, mother, guardian — name, phone, email, occupation |
| Address details | Current + permanent address with pin code |
| Previous education | Last school/college, marks, transfer certificate |
| Medical info | Allergies, conditions, emergency contact |
| Document upload | Aadhar, birth certificate, marksheets, photos |
| Student categories | General, OBC, SC, ST, EWS — for fee concession |
| Sibling linking | Link siblings studying in the same institution |
| Student transfer | Transfer between sections, branches, or withdraw |
| Student ID card | Generate printable ID cards with barcode/QR |
| Bulk import | Import student data from Excel/CSV |
| Student timeline | Complete activity log per student |
| Student status | Active, Inactive, Passed Out, Transferred, Dropped |

---

### MODULE 4: Attendance Management

| Feature | Description |
|---|---|
| Daily attendance | Mark present/absent/late/half-day per class |
| Subject-wise attendance | Track attendance per subject (college/coaching) |
| Biometric integration | Link with biometric devices (future API) |
| QR code attendance | Students scan QR to mark attendance |
| GPS-based attendance | For field visits or remote classes |
| Teacher attendance | Track staff attendance separately |
| Attendance dashboard | Real-time stats — today, weekly, monthly |
| Attendance reports | Detailed reports with filters (date range, class, student) |
| Absentee alerts | Auto SMS/notification to parents for absence |
| Attendance percentage | Auto-calculate for eligibility (75% rule, etc.) |
| Leave management | Students can apply for leave, teachers approve |
| Attendance calendar | Visual calendar view with color-coded days |
| Bulk attendance | Mark attendance for entire class in one tap |
| Late arrival tracking | Record exact arrival time for late students |
| Attendance correction | Edit past attendance with audit trail |

---

### MODULE 5: Fee Management

| Feature | Description |
|---|---|
| Fee structure setup | Define fee types — tuition, transport, lab, library, exam |
| Fee plans | Monthly, quarterly, yearly, one-time |
| Fee assignment | Assign fee structures to classes/batches |
| Fee collection | Record payments — cash, UPI, card, bank transfer, cheque |
| Invoice generation | Auto-generate fee receipts (printable/PDF) |
| Due date tracking | Set due dates with grace period |
| Late fee | Auto-calculate penalty after due date |
| Fee concession | Scholarships, sibling discount, category-based discount |
| Partial payment | Accept installments, track remaining balance |
| Fee reminders | Auto SMS/notification for upcoming and overdue fees |
| Payment history | Complete transaction log per student |
| Fee defaulter list | Filter students with pending fees |
| Refund management | Process refunds for withdrawals |
| Fee analytics | Collection vs. pending, month-wise trends |
| Online payment gateway | Razorpay/Stripe integration (future) |
| Bulk fee assignment | Assign fees to entire class at once |
| Fee receipt book | Sequential receipt numbers with institution branding |
| Tax/GST support | GST-compliant invoicing for coaching centers |

---

### MODULE 6: Timetable & Scheduling

| Feature | Description |
|---|---|
| Timetable builder | Drag-and-drop period/class/teacher assignment |
| Auto timetable generation | Conflict-free auto-scheduling algorithm |
| Teacher workload view | See each teacher's weekly schedule |
| Substitute management | Assign substitute teachers for absent staff |
| Room allocation | Prevent double-booking of rooms |
| Exam schedule | Create exam timetables with room/invigilator assignment |
| Student view | Students see their personalized timetable |
| Period swap | Quick swap periods between teachers |
| Free period tracking | Identify teacher free periods for extra classes |
| Timetable versioning | Keep history of timetable changes |

---

### MODULE 7: Exam & Results Management

| Feature | Description |
|---|---|
| Exam creation | Define exams — unit test, mid-term, final, practice test |
| Exam types | Written, MCQ, practical, viva, online |
| Marks entry | Teachers enter marks per subject per student |
| Grade system | Define grading — percentage, CGPA, letter grades |
| Result generation | Auto-calculate totals, percentages, ranks |
| Report card | Generate printable report cards with institution branding |
| Performance graph | Visual charts — subject-wise, exam-wise trends |
| Class topper list | Auto-identify top performers |
| Pass/fail rules | Define passing criteria per subject/exam |
| Marksheet template | Customizable templates for different boards |
| Re-exam management | Track re-exam eligibility and results |
| Internal vs External | Separate internal assessment and board exam marks |
| Comparative analysis | Compare performance across classes/sections |
| Parent view | Parents can see results on their dashboard |

---

### MODULE 8: Coaching/Tuition Center Specific

| Feature | Description |
|---|---|
| Batch management | Create batches — JEE Morning, NEET Evening, etc. |
| Batch transfer | Move students between batches |
| Test series | Create scheduled test series with syllabus mapping |
| Rank tracking | Track student rank across tests and all-India level |
| Study material | Upload PDFs, videos, notes per batch/subject |
| Doubt forum | Students post doubts, teachers respond |
| Demo class | Track demo/trial class requests and conversions |
| Batch strength | Monitor batch capacity vs enrolled students |
| Topic-wise progress | Track completion of syllabus topics |
| Practice questions | Question bank with difficulty levels |
| DPP (Daily Practice Problems) | Auto-assign daily problem sets |
| Performance comparison | Compare with batch average, topper |
| Counseling records | Track career/academic counseling sessions |
| Alumni tracking | Track where past students got admitted |
| Referral system | Track student referrals and reward points |

---

### MODULE 9: Teacher/Staff Management

| Feature | Description |
|---|---|
| Staff registration | Full profile — qualifications, experience, specialization |
| Staff categories | Teaching, non-teaching, admin, support |
| Subject mapping | Assign subjects and classes to teachers |
| Staff attendance | Daily check-in/check-out tracking |
| Leave management | Apply, approve, reject leave requests |
| Leave balance | Track earned, casual, sick, maternity leave |
| Payroll overview | Basic salary, deductions, net pay display |
| Staff ID card | Generate staff identity cards |
| Performance review | Track teacher feedback and ratings |
| Document management | Store teacher certificates, agreements |
| Staff directory | Searchable staff list with contact details |
| Resignation/Termination | Manage staff exit process |

---

### MODULE 10: Communication Hub

| Feature | Description |
|---|---|
| Announcements | Institution-wide or class-specific announcements |
| Push notifications | Real-time alerts to mobile app |
| SMS integration | Send SMS for attendance, fees, results (future API) |
| Email notifications | Automated emails for important events |
| In-app messaging | Direct messaging between teachers, parents, admin |
| Circular/Notice | Digital notice board with acknowledgment tracking |
| Event calendar | Upcoming events, PTM dates, exam schedules |
| Emergency alerts | Instant broadcast for emergencies |
| Feedback/Complaints | Parents and students can submit feedback |
| Newsletter | Monthly/weekly digital newsletter |
| WhatsApp integration | Send updates via WhatsApp Business API (future) |

---

### MODULE 11: Transport Management

| Feature | Description |
|---|---|
| Route management | Define bus routes with stops |
| Vehicle details | Bus number, capacity, driver, conductor info |
| Student route assignment | Map students to routes |
| Transport fee | Separate transport fee management |
| GPS tracking | Real-time bus location (future hardware integration) |
| Driver details | License, contact, emergency info |
| Pick-up/Drop time | Expected vs actual timings |
| Transport reports | Route-wise student lists |

---

### MODULE 12: Library Management

| Feature | Description |
|---|---|
| Book catalog | Add books with ISBN, title, author, category, rack location |
| Book issue/return | Track which student has which book |
| Due date & fine | Auto-calculate overdue fines |
| Book search | Search by title, author, category, ISBN |
| Digital library | Upload e-books, PDFs, reference material |
| Book reservation | Reserve books that are currently issued |
| Stock management | Track total, available, damaged, lost books |
| Reading history | Per-student borrowing history |
| Barcode scanning | Scan book barcode for quick issue/return |
| Library card | Generate library membership cards |

---

### MODULE 13: Hostel Management

| Feature | Description |
|---|---|
| Room allocation | Assign rooms with bed number |
| Hostel fee | Separate hostel fee tracking |
| Mess management | Meal plans, menu display |
| Visitor log | Track hostel visitors with in/out time |
| Room change | Transfer between rooms/blocks |
| Hostel attendance | Night attendance / roll call |
| Complaint register | Maintenance and other complaints |
| Warden details | Warden contact and assignment |

---

### MODULE 14: Reports & Analytics Dashboard

| Feature | Description |
|---|---|
| Admin dashboard | Key metrics at a glance — total students, fee collection, attendance |
| Attendance analytics | Trends, defaulters, class-wise comparison |
| Fee analytics | Collection rate, pending amount, month-wise revenue |
| Exam analytics | Pass percentage, average scores, subject-wise analysis |
| Student growth | Enrollment trends year-over-year |
| Custom reports | Generate reports with custom filters and date ranges |
| Export to Excel/PDF | Download any report as Excel or PDF |
| Graphical charts | Bar, pie, line charts for visual insights |
| Class-wise summary | Overview of each class — strength, attendance, results |
| Teacher performance | Based on student results and feedback |
| Predictive insights | Students at risk of dropping out (future ML) |

---

### MODULE 15: Parent Portal / App

| Feature | Description |
|---|---|
| Child's dashboard | Attendance, marks, fee status at a glance |
| Multiple children | Parents with multiple kids see all in one app |
| Attendance alerts | Real-time notification when child is marked absent |
| Fee payment | View invoices and pay online (future) |
| Result viewing | See report cards and performance graphs |
| Teacher messaging | Direct message to class teacher |
| Leave application | Apply for child's leave from app |
| Event calendar | See upcoming school events |
| Homework/Assignments | View assigned homework and due dates |
| Daily diary | Digital daily diary from teachers |
| Bus tracking | Real-time bus location (future) |
| Photo gallery | View event photos shared by school |

---

### MODULE 16: Homework & Assignment Management

| Feature | Description |
|---|---|
| Create assignment | Title, description, subject, due date, attachments |
| Assign to class/batch | Target specific classes or batches |
| Submission tracking | Track who submitted and who didn't |
| Online submission | Students upload answers/files |
| Grading | Teachers grade submissions with remarks |
| Late submission | Flag and track late submissions |
| Assignment history | Archive of all past assignments |
| Recurring assignments | Weekly/daily auto-recurring tasks |

---

### MODULE 17: Inventory & Assets

| Feature | Description |
|---|---|
| Asset register | Track furniture, equipment, electronics |
| Lab equipment | Science lab, computer lab inventory |
| Stationery stock | Track consumables and reorder alerts |
| Asset allocation | Assign assets to rooms/departments |
| Maintenance log | Track repairs and maintenance history |
| Vendor management | Supplier details for procurement |
| Purchase orders | Create and track purchase requests |
| Depreciation tracking | Track asset value over time |

---

### MODULE 18: Certificate & Document Generation

| Feature | Description |
|---|---|
| Transfer certificate | Auto-generate TC with all required fields |
| Bonafide certificate | Generate bonafide/enrollment certificates |
| Character certificate | Generate character certificates |
| Custom certificates | Define custom certificate templates |
| Migration certificate | For students transferring to other boards |
| Experience certificate | For staff members |
| Bulk generation | Generate certificates for entire class |
| QR verification | QR code on certificates for authenticity verification |
| Digital signature | Admin's digital signature on documents |

---

### MODULE 19: Online Classes & LMS (Future Enhancement)

| Feature | Description |
|---|---|
| Live class integration | Zoom/Google Meet links per period |
| Recorded lectures | Upload and organize recorded videos |
| Study material hub | Centralized resource library |
| Online quiz | Create and auto-grade quizzes |
| Discussion forum | Subject-wise discussion threads |
| Progress tracking | Track video completion, quiz attempts |
| Content scheduling | Schedule content release by date |

---

### MODULE 20: Settings & Configuration

| Feature | Description |
|---|---|
| General settings | App name, theme, language, timezone |
| Notification preferences | Configure which alerts to send |
| Data backup | Manual/auto backup to cloud |
| User management | Create, edit, deactivate user accounts |
| Audit log | Track who changed what and when |
| SMS/Email templates | Customize message templates |
| Receipt templates | Customize fee receipt layout |
| Report card templates | Customize report card design |
| Import/Export data | Bulk data migration tools |
| Multi-language support | English, Hindi, regional languages |
| Dark mode | Light/dark theme toggle |
| App version info | About page with version, support contact |

---

## Screen Flow (User Journey)

```
Splash Screen
    │
    ▼
Login Screen (Role Selection)
    │
    ├── Admin ──────────► Admin Dashboard
    │                         ├── Student Management
    │                         ├── Staff Management
    │                         ├── Fee Management
    │                         ├── Attendance Overview
    │                         ├── Exam & Results
    │                         ├── Timetable
    │                         ├── Communication
    │                         ├── Reports & Analytics
    │                         ├── Transport
    │                         ├── Library
    │                         ├── Hostel
    │                         ├── Settings
    │                         └── Certificate Generation
    │
    ├── Teacher ────────► Teacher Dashboard
    │                         ├── My Classes
    │                         ├── Mark Attendance
    │                         ├── Enter Marks
    │                         ├── Assignments
    │                         ├── My Timetable
    │                         ├── Student Profiles
    │                         ├── Leave Application
    │                         └── Announcements
    │
    ├── Student ────────► Student Dashboard
    │                         ├── My Attendance
    │                         ├── My Results
    │                         ├── Fee Status
    │                         ├── Timetable
    │                         ├── Assignments
    │                         ├── Study Material
    │                         ├── Leave Application
    │                         └── Notifications
    │
    └── Parent ─────────► Parent Dashboard
                              ├── Child's Attendance
                              ├── Child's Results
                              ├── Fee Payment
                              ├── Teacher Contact
                              ├── Leave Application
                              ├── Event Calendar
                              └── Notifications
```

---

## Selling Points (Why Schools/Colleges Should Buy This)

### For Sales Pitch

1. **All-in-One Solution** — No need for 5 different apps for attendance, fees, results, etc.
2. **Multi-Platform** — Works on Android, iOS, Web, and Desktop from a single codebase
3. **Offline Capable** — Mark attendance even without internet, syncs later
4. **Parent Engagement** — Parents stay informed in real-time, reducing phone calls to school
5. **Paperless Operations** — Digital certificates, receipts, report cards — save printing costs
6. **Data Security** — Role-based access ensures only authorized users see sensitive data
7. **Cost Effective** — One subscription replaces multiple software tools
8. **Easy Migration** — Bulk import from Excel means quick onboarding
9. **Custom Branding** — Institution's logo, name, and colors throughout the app
10. **Scalable** — Works for 50-student tuition center to 5000-student college
11. **Real-time Analytics** — Make data-driven decisions with live dashboards
12. **Compliance Ready** — Generate government-required reports and certificates
13. **Multi-Branch** — Manage multiple branches from a single admin panel
14. **Coaching Specific Features** — Test series, rank tracking, DPP — features competitors lack
15. **Regular Updates** — Continuous feature additions and improvements

---

## Pricing Model (Suggested)

| Plan | Target | Features |
|---|---|---|
| **Starter** | Tuition Centers (up to 100 students) | Attendance, Fee, Student Management, Basic Reports |
| **Standard** | Schools (up to 500 students) | All Starter + Exam, Timetable, Parent App, Communication |
| **Professional** | Colleges (up to 2000 students) | All Standard + Hostel, Library, Transport, Advanced Analytics |
| **Enterprise** | Large Institutions (unlimited) | All Professional + Multi-Branch, Custom Modules, Priority Support |

---

## Implementation Priority (Recommended Order)

### Phase 1 — Core (Build First)
1. Authentication & Role Management
2. Student Management (Registration + Profile)
3. Attendance Management
4. Fee Management
5. Admin Dashboard

### Phase 2 — Academic
6. Timetable & Scheduling
7. Exam & Results Management
8. Homework & Assignment Management
9. Teacher/Staff Management

### Phase 3 — Communication & Parents
10. Communication Hub
11. Parent Portal
12. Certificate Generation

### Phase 4 — Extended Modules
13. Coaching Center Specific Features
14. Transport Management
15. Library Management
16. Hostel Management

### Phase 5 — Advanced
17. Reports & Analytics Dashboard
18. Inventory & Assets
19. Online Classes & LMS
20. Settings & Configuration

---

## Folder Structure (Recommended for Flutter)

```
lib/
├── main.dart
├── app.dart
├── core/
│   ├── constants/
│   ├── theme/
│   ├── utils/
│   ├── widgets/          # Shared/reusable widgets
│   └── routes/
├── features/
│   ├── auth/
│   │   ├── screens/
│   │   ├── widgets/
│   │   └── models/
│   ├── dashboard/
│   │   ├── admin/
│   │   ├── teacher/
│   │   ├── student/
│   │   └── parent/
│   ├── students/
│   │   ├── screens/
│   │   ├── widgets/
│   │   └── models/
│   ├── attendance/
│   ├── fees/
│   ├── exams/
│   ├── timetable/
│   ├── staff/
│   ├── communication/
│   ├── transport/
│   ├── library/
│   ├── hostel/
│   ├── assignments/
│   ├── certificates/
│   ├── reports/
│   ├── coaching/        # Coaching-specific features
│   └── settings/
├── data/
│   ├── hardcoded/        # Hardcoded/mock data (Phase 1)
│   ├── models/
│   ├── repositories/
│   └── services/         # API services (future)
└── config/
    ├── app_config.dart
    └── api_config.dart
```

---

## Competitor Comparison

| Feature | DMS (Our App) | Teachmint | MyClassCampus | Fedena |
|---|---|---|---|---|
| Coaching Center Module | Yes | Limited | No | No |
| Test Series & Ranking | Yes | No | No | No |
| Multi-Platform (Mobile + Web + Desktop) | Yes | Mobile + Web | Web Only | Web Only |
| Offline Attendance | Yes | No | No | No |
| Custom Certificate Templates | Yes | No | Limited | Yes |
| Parent App | Yes | Yes | Limited | No |
| Fee with GST | Yes | No | Yes | Yes |
| Hostel Management | Yes | No | Yes | Yes |
| Library Management | Yes | No | Yes | Yes |
| Multi-Branch | Yes | Yes | Yes | Yes |
| DPP / Daily Practice | Yes | No | No | No |
| Alumni Tracking | Yes | No | No | Limited |

---

---

## Development Progress Tracker

### Build Status (as of 14 July 2026)

| # | Module / Agent | Files Created | Screens | Status |
|---|---|---|---|---|
| Agent 1 | Core Foundation | 28 Dart files | Models, Widgets, Theme, Routes, Mock Data, Constants | DONE |
| Agent 2 | Auth Module | 5 screens | Splash, Login, Role Selection, Forgot Password, OTP Login | DONE |
| Agent 3 | Admin + Students | 4 screens | Admin Dashboard, Student List, Student Detail, Add Student | DONE |
| Agent 4 | Attendance | 3 screens | Attendance List, Mark Attendance, Attendance Report | DONE |
| Agent 5 | Fee Management | 3 screens | Fee List, Fee Detail/Receipt, Collect Fee | DONE |
| Agent 6 | Dashboards + More | 13 screens | Teacher/Student/Parent Dashboards, Teacher List/Detail, Exam List/Detail, Timetable, Event List/Detail, Announcements, Profile, Settings | DONE |
| Icons | App Icon & Logo | 6 files | SVG icons (color + B&W), PNG icons, Logo widget, Icon generator | DONE |

### Total Screens Built: ~28 screens
### Total Dart Files: ~50+ files

### Files Structure Created

```
lib/
  main.dart
  core/
    constants/
      app_colors.dart
      app_constants.dart
      app_images.dart
      app_text_styles.dart
    routes/
      app_routes.dart
    theme/
      app_theme.dart
    widgets/
      custom_app_bar.dart
      custom_card.dart
      dms_logo.dart
      app_icon_generator.dart
      empty_state_widget.dart
      profile_avatar.dart
      search_bar_widget.dart
      section_header.dart
      shimmer_loading.dart
      stat_card.dart
      status_badge.dart
      student_list_tile.dart
  data/
    models/
      announcement_model.dart
      attendance_model.dart
      class_model.dart
      event_model.dart
      exam_model.dart
      fee_model.dart
      student_model.dart
      teacher_model.dart
      timetable_model.dart
      user_model.dart
    hardcoded/
      mock_data.dart
  features/
    auth/screens/
      splash_screen.dart
      login_screen.dart
      role_selection_screen.dart
      forgot_password_screen.dart
      otp_login_screen.dart
    dashboard/
      admin/admin_dashboard_screen.dart
      teacher/teacher_dashboard_screen.dart
      student/student_dashboard_screen.dart
      parent/parent_dashboard_screen.dart
    students/screens/
      student_list_screen.dart
      student_detail_screen.dart
      add_student_screen.dart
    attendance/screens/
      attendance_list_screen.dart
      mark_attendance_screen.dart
      attendance_report_screen.dart
    fees/screens/
      fee_list_screen.dart
      fee_detail_screen.dart
      collect_fee_screen.dart
    teachers/screens/
      teacher_list_screen.dart
      teacher_detail_screen.dart
    exams/screens/
      exam_list_screen.dart
      exam_detail_screen.dart
    timetable/screens/
      timetable_screen.dart
    events/screens/
      event_list_screen.dart
      event_detail_screen.dart
    communication/screens/
      announcement_list_screen.dart
    profile/screens/
      profile_screen.dart
    settings/screens/
      settings_screen.dart
assets/
  icons/
    dms_icon.svg          (Color - Blue)
    dms_icon_bw.svg       (Black & White)
    dms_icon_1024.png     (Launcher icon)
    dms_icon_foreground.png
  images/
```

### Packages Used

| Package | Version | Purpose |
|---|---|---|
| cached_network_image | ^3.3.1 | Network image caching with placeholder |
| shimmer | ^3.0.0 | Loading shimmer effects |
| google_fonts | ^6.1.0 | Poppins font throughout |
| fl_chart | ^0.69.0 | Charts and graphs |
| intl | ^0.19.0 | Date formatting, currency formatting |
| percent_indicator | ^4.2.3 | Circular/linear progress indicators |
| flutter_svg | ^2.0.10 | SVG rendering |
| flutter_launcher_icons | ^0.14.3 | App icon generation (dev dependency) |

### Pending / Next Steps

- [ ] Merge route file (multiple agents edited app_routes.dart — needs consolidation)
- [ ] Add responsive utilities for all devices (mobile, tablet, iPad, desktop)
- [ ] Run `flutter analyze` and fix any compile issues
- [ ] Rename project folder from `dms` to `dms_app`
- [ ] Run `flutter pub get` to install all dependencies
- [ ] Run `flutter pub run flutter_launcher_icons` to generate platform icons
- [ ] Test on emulator/device
- [ ] Connect to real API and database (Phase 2)
- [ ] Add state management (Provider / Riverpod / BLoC)
- [ ] Add local storage (Hive / SharedPreferences)
- [ ] Add push notifications (Firebase)
- [ ] Add payment gateway integration (Razorpay)
- [ ] Add PDF generation for receipts and reports
- [ ] Add multi-language support
- [ ] Play Store / App Store submission

---

*Document Version: 2.0*
*Created: July 2026*
*Last Updated: 14 July 2026*
*App Name: DMS — Data Management System*
*Status: UI Phase Complete — Hardcoded Data — All 28+ Screens Built*
