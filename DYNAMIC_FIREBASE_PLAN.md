# DMS — Firebase Dynamic Data Migration Plan

## Why Firebase?

| Feature | Firebase Advantage |
|---|---|
| Authentication | Email/Password, Phone OTP, Google Sign-In — built-in, no backend needed |
| Database | Cloud Firestore — real-time sync, offline support, auto-scaling |
| Storage | Firebase Storage — student photos, documents, certificates |
| Notifications | FCM — push notifications to parents, teachers, students |
| Analytics | Track app usage, screen views, user behavior |
| Free Tier | 50K reads/day, 20K writes/day, 1GB storage — enough for small-medium schools |
| No Server | Fully serverless — no backend to build or maintain |

---

## Firebase Packages to Add (All FREE Plan Compatible)

```yaml
# pubspec.yaml — add these
dependencies:
  # Firebase Core (REQUIRED)
  firebase_core: ^4.12.0

  # Authentication (FREE — unlimited users)
  firebase_auth: ^6.5.5
  google_sign_in: ^7.2.0

  # Database (FREE — 50K reads, 20K writes/day)
  cloud_firestore: ^6.7.0

  # File Storage (FREE — 5GB storage, 1GB/day download)
  firebase_storage: ^13.4.4

  # Push Notifications (FREE — unlimited)
  firebase_messaging: ^16.4.2

  # Analytics (FREE — unlimited)
  firebase_analytics: ^12.4.4

  # State Management
  provider: ^6.1.2

  # Image handling (for photo uploads)
  image_picker: ^1.1.2
  image_cropper: ^8.0.2

  # Local notifications (no Cloud Functions needed)
  flutter_local_notifications: ^18.0.1
```

**NOT using (requires Blaze/paid plan):**
- ~~cloud_functions~~ — Cloud Functions not available on Spark
- ~~firebase_ml~~ — ML features not on free plan
- No server-side scheduled triggers

---

## Firestore Database Structure

### Collections & Documents

```
📁 schools/{schoolId}
    ├── name: "Sunrise International Academy"
    ├── address: "42, Knowledge Park, Noida"
    ├── phone: "+91 120 4567890"
    ├── email: "info@sunriseacademy.edu.in"
    ├── logo: "https://storage.firebase.com/..."
    ├── academicYear: "2025-2026"
    ├── createdAt: Timestamp
    └── adminIds: ["uid1", "uid2"]

📁 users/{userId}
    ├── uid: "firebase-auth-uid"
    ├── name: "Dr. Rajesh Kumar"
    ├── email: "admin@sunriseacademy.edu.in"
    ├── phone: "+91 9876543210"
    ├── role: "admin" | "teacher" | "student" | "parent"
    ├── profileImage: "https://storage.firebase.com/..."
    ├── schoolId: "school001"
    ├── isActive: true
    ├── createdAt: Timestamp
    └── linkedStudentIds: ["stu001"] (parents only)

📁 students/{studentId}
    ├── uid: "firebase-auth-uid" (links to users collection)
    ├── name: "Aarav Patel"
    ├── email: "aarav@student.edu.in"
    ├── phone: "+91 9876543212"
    ├── profileImage: "https://..."
    ├── enrollmentNo: "SIA2025001"
    ├── classId: "class001"
    ├── className: "Class 9"  (denormalized for quick reads)
    ├── section: "A"
    ├── rollNo: 1
    ├── dateOfBirth: Timestamp
    ├── gender: "Male"
    ├── bloodGroup: "B+"
    ├── address: "123 Street, Noida"
    ├── fatherName: "Ramesh Patel"
    ├── fatherPhone: "+91 9876543213"
    ├── motherName: "Priya Patel"
    ├── motherPhone: "+91 9876543214"
    ├── guardianName: ""
    ├── guardianPhone: ""
    ├── admissionDate: Timestamp
    ├── category: "General"
    ├── status: "Active"
    ├── schoolId: "school001"
    └── createdAt: Timestamp

📁 teachers/{teacherId}
    ├── uid: "firebase-auth-uid"
    ├── name: "Sunita Sharma"
    ├── email: "sunita@school.edu.in"
    ├── phone: "+91 9876543211"
    ├── profileImage: "https://..."
    ├── employeeId: "EMP002"
    ├── qualification: "M.Sc. Mathematics"
    ├── specialization: "Calculus & Algebra"
    ├── subjects: ["Mathematics"]
    ├── classIds: ["class001", "class002"]
    ├── joiningDate: Timestamp
    ├── experience: 14
    ├── department: "Mathematics"
    ├── designation: "Head of Department"
    ├── salary: 95000
    ├── status: "Active"
    ├── schoolId: "school001"
    └── createdAt: Timestamp

📁 classes/{classId}
    ├── className: "Class 9"
    ├── section: "A"
    ├── classTeacherId: "teacher001"
    ├── classTeacherName: "Priya Menon" (denormalized)
    ├── subjects: ["English", "Hindi", "Mathematics", "Science", "Social Studies"]
    ├── totalStudents: 12 (auto-updated via Cloud Function)
    ├── roomNo: "201"
    ├── schoolId: "school001"
    └── createdAt: Timestamp

📁 attendance/{attendanceId}
    ├── studentId: "stu001"
    ├── studentName: "Aarav Patel" (denormalized)
    ├── classId: "class001"
    ├── date: Timestamp (date only, no time)
    ├── status: "Present" | "Absent" | "Late" | "Half Day"
    ├── markedBy: "teacher001"
    ├── remarks: ""
    ├── schoolId: "school001"
    └── createdAt: Timestamp

📁 fees/{feeId}
    ├── studentId: "stu001"
    ├── studentName: "Aarav Patel" (denormalized)
    ├── classId: "class001"
    ├── feeType: "Tuition Fee"
    ├── amount: 15000
    ├── dueDate: Timestamp
    ├── paidDate: Timestamp | null
    ├── status: "Paid" | "Pending" | "Overdue" | "Partial"
    ├── paymentMethod: "UPI"
    ├── receiptNo: "RCPT2025001"
    ├── lateFee: 0
    ├── discount: 0
    ├── schoolId: "school001"
    └── createdAt: Timestamp

📁 exams/{examId}
    ├── examName: "Mid Term Examination"
    ├── examType: "Mid Term"
    ├── classId: "class001"
    ├── className: "Class 9-A"
    ├── subject: "Mathematics"
    ├── date: Timestamp
    ├── totalMarks: 100
    ├── schoolId: "school001"
    └── createdAt: Timestamp
    📁 results/{resultId}  (subcollection)
        ├── studentId: "stu001"
        ├── studentName: "Aarav Patel"
        ├── marksObtained: 87
        ├── grade: "A"
        └── rank: 3

📁 timetables/{timetableId}
    ├── classId: "class001"
    ├── className: "Class 9-A"
    ├── day: "Monday"
    ├── schoolId: "school001"
    └── periods: [
          {periodNo: 1, subject: "Mathematics", teacherId: "t001",
           teacherName: "Sunita Sharma", startTime: "08:00 AM",
           endTime: "08:45 AM", roomNo: "201"},
          ...
        ]

📁 events/{eventId}
    ├── title: "Annual Science Exhibition"
    ├── description: "..."
    ├── date: Timestamp
    ├── time: "10:00 AM"
    ├── venue: "Main Auditorium"
    ├── type: "Academic" | "Cultural" | "Sports"
    ├── imageUrl: "https://..."
    ├── schoolId: "school001"
    └── createdAt: Timestamp

📁 announcements/{announcementId}
    ├── title: "Fee Submission Deadline"
    ├── message: "..."
    ├── postedBy: "Dr. Rajesh Kumar"
    ├── postedByUid: "uid001"
    ├── targetAudience: "All" | "Teachers" | "Students" | "Parents"
    ├── priority: "Normal" | "Important" | "Urgent"
    ├── schoolId: "school001"
    └── createdAt: Timestamp
```

---

## What Stays Hardcoded (NOT from Firebase)

| Item | Reason |
|---|---|
| Online images (randomuser.me, unsplash) | Placeholder images — will be replaced by Firebase Storage uploads |
| App colors, text styles, theme | UI config — belongs in code, not database |
| Class names list (Class 9, 10, 11, 12) | Dropdown options — rarely change |
| Subject lists | Dropdown options |
| Blood groups, categories, gender options | Static enum data |
| Fee types, payment methods | Dropdown options |
| Period timings | School-specific config (could be dynamic later) |
| App constants (version, name) | Build-time constants |

---

## What Becomes Dynamic (FROM Firebase)

| Data | Current Source | Firebase Source |
|---|---|---|
| User login/signup | Hardcoded any-credentials | Firebase Auth (email + OTP) |
| User profiles | MockData.users | Firestore `users` collection |
| Student records (30) | MockData.students | Firestore `students` collection |
| Teacher records (15) | MockData.teachers | Firestore `teachers` collection |
| Class records (8) | MockData.classes | Firestore `classes` collection |
| Attendance records | MockData.attendance | Firestore `attendance` collection |
| Fee records | MockData.fees | Firestore `fees` collection |
| Exam records | MockData.exams | Firestore `exams` collection |
| Timetable records | MockData.timetables | Firestore `timetables` collection |
| Events | MockData.events | Firestore `events` collection |
| Announcements | MockData.announcements | Firestore `announcements` collection |
| Student profile photos | randomuser.me URLs | Firebase Storage uploads |
| Documents (certificates) | Not implemented | Firebase Storage |
| Push notifications | Not implemented | Firebase Cloud Messaging |
| Password reset | Shows SnackBar only | Firebase Auth `sendPasswordResetEmail()` |

---

## Architecture — Repository Pattern

```
┌──────────────┐     ┌──────────────┐     ┌──────────────┐
│   UI/Screen  │────▶│  Repository  │────▶│  Firebase     │
│   (Widgets)  │     │  (Abstract)  │     │  (Firestore/  │
│              │◀────│              │◀────│   Auth/Storage)│
└──────────────┘     └──────────────┘     └──────────────┘
                            │
                     ┌──────┴──────┐
                     │  Provider   │
                     │  (State)    │
                     └─────────────┘
```

### New Folder Structure

```
lib/
  data/
    models/          ← KEEP existing models, add fromJson/toJson
    hardcoded/       ← KEEP as fallback/offline data
    repositories/    ← NEW: abstract + firebase implementations
      auth_repository.dart
      student_repository.dart
      teacher_repository.dart
      attendance_repository.dart
      fee_repository.dart
      exam_repository.dart
      class_repository.dart
      event_repository.dart
      announcement_repository.dart
      timetable_repository.dart
    services/        ← NEW: Firebase service wrappers
      firebase_auth_service.dart
      firestore_service.dart
      storage_service.dart
      notification_service.dart
    providers/       ← NEW: State management
      auth_provider.dart
      student_provider.dart
      teacher_provider.dart
      attendance_provider.dart
      fee_provider.dart
```

---

## Implementation Phases

### PHASE 1: Firebase Setup + Auth (Do First)

**Files to create/modify:**

| Task | Details |
|---|---|
| Create Firebase project | Go to console.firebase.google.com, create "DMS" project |
| Run `flutterfire configure` | Generates `firebase_options.dart` automatically |
| Update `main.dart` | Add `Firebase.initializeApp()` before `runApp()` |
| Add packages to `pubspec.yaml` | firebase_core, firebase_auth, cloud_firestore, provider |
| Create `firebase_auth_service.dart` | Email login, OTP login, Google sign-in, password reset, logout |
| Create `auth_provider.dart` | Manages auth state, current user, role |
| Update `login_screen.dart` | Replace hardcoded login with Firebase Auth |
| Update `otp_login_screen.dart` | Replace fake OTP with Firebase Phone Auth |
| Update `forgot_password_screen.dart` | Use `sendPasswordResetEmail()` |
| Update `splash_screen.dart` | Check `FirebaseAuth.instance.currentUser` to auto-login |
| Update `role_selection_screen.dart` | Fetch role from Firestore `users` collection |
| Update `profile_screen.dart` | Load from Firestore, enable sign out |

**Auth Flow:**
```
App Start → Check FirebaseAuth.currentUser
  ├── NULL → Login Screen
  │     ├── Email/Password → Firebase signInWithEmailAndPassword()
  │     ├── Phone OTP → Firebase verifyPhoneNumber() + signInWithCredential()
  │     └── Google → Google Sign-In + signInWithCredential()
  └── EXISTS → Fetch user doc from Firestore
        ├── Has role → Go to respective dashboard
        └── No role → Role Selection (first time)
```

### PHASE 2: Student & Teacher Data (Firestore)

| Task | Details |
|---|---|
| Add `fromJson()` / `toJson()` to `StudentModel` | Convert to/from Firestore maps |
| Add `fromJson()` / `toJson()` to `TeacherModel` | Convert to/from Firestore maps |
| Create `student_repository.dart` | CRUD: getAll, getById, add, update, delete, getByClass |
| Create `teacher_repository.dart` | CRUD: getAll, getById, add, update, delete, getByDept |
| Create `student_provider.dart` | Holds list, handles loading/error states |
| Create `teacher_provider.dart` | Holds list, handles loading/error states |
| Update `student_list_screen.dart` | Use Provider instead of MockData |
| Update `student_detail_screen.dart` | Fetch from Firestore |
| Update `add_student_screen.dart` | Write to Firestore |
| Update `teacher_list_screen.dart` | Use Provider |
| Update `teacher_detail_screen.dart` | Fetch from Firestore |
| Seed Firestore | Upload existing MockData as initial data |

**Example Repository:**
```dart
class StudentRepository {
  final _collection = FirebaseFirestore.instance.collection('students');

  Stream<List<StudentModel>> getStudents(String schoolId) {
    return _collection
        .where('schoolId', isEqualTo: schoolId)
        .orderBy('name')
        .snapshots()
        .map((snap) => snap.docs
            .map((doc) => StudentModel.fromJson(doc.id, doc.data()))
            .toList());
  }

  Future<void> addStudent(StudentModel student) async {
    await _collection.add(student.toJson());
  }

  Future<void> updateStudent(String id, Map<String, dynamic> data) async {
    await _collection.doc(id).update(data);
  }

  Future<void> deleteStudent(String id) async {
    await _collection.doc(id).delete();
  }
}
```

### PHASE 3: Attendance & Fees (Firestore)

| Task | Details |
|---|---|
| Add `fromJson()` / `toJson()` to `AttendanceModel` | Firestore conversion |
| Add `fromJson()` / `toJson()` to `FeeModel` | Firestore conversion |
| Create `attendance_repository.dart` | Mark, fetch by date/class/student |
| Create `fee_repository.dart` | Create fee, collect payment, fetch by student |
| Create `attendance_provider.dart` | Today's attendance, reports |
| Create `fee_provider.dart` | Fee tracking, collection stats |
| Update attendance screens | Stream from Firestore |
| Update fee screens | Stream from Firestore |

### PHASE 4: Exams, Timetable, Events, Announcements

| Task | Details |
|---|---|
| Add `fromJson()` / `toJson()` to remaining models | ExamModel, TimetableModel, EventModel, AnnouncementModel |
| Create repositories for each | CRUD operations |
| Create providers for each | State management |
| Update all remaining screens | Replace MockData with Provider |

### PHASE 5: Storage & Notifications (FREE PLAN SAFE)

| Task | Details |
|---|---|
| Create `storage_service.dart` | Upload student/teacher photos (compress to <200KB before upload) |
| Update `add_student_screen.dart` | Photo upload from camera/gallery using `image_picker` |
| Add image picker | `image_picker` package + `image_cropper` for resizing |
| FCM setup | Topic-based notifications (no Cloud Functions needed) |
| Local notifications | Use `flutter_local_notifications` for scheduled reminders |

**NOTE:** On Spark (free) plan, Cloud Functions are NOT available. So:
- Push notifications: Use FCM topic messaging (send from Firebase Console manually, or use a free third-party tool)
- Scheduled reminders: Use `flutter_local_notifications` for local alerts (fee due dates, exam dates)
- No server-side triggers — all notification logic runs on the client

### PHASE 6: Offline Support & Free Tier Optimization

| Task | Details |
|---|---|
| Enable Firestore offline persistence | `FirebaseFirestore.instance.settings = Settings(persistenceEnabled: true)` — cached reads are FREE |
| Batch initial load | On app start, load all students/teachers once, store in Provider — avoids repeated reads |
| Use `.get()` for reports | Don't use `.snapshots()` (real-time) for reports/analytics — use one-time `.get()` |
| Compress images | Use `image_cropper` to resize photos to 300x300 before upload (saves storage) |
| Add Firestore indexes | Composite indexes for queries (date + classId, studentId + status) |
| Security rules | Deploy role-based access rules via `firebase deploy --only firestore:rules` |
| Monitor usage | Check Firebase Console → Usage tab daily to stay within limits |

---

## Model Changes Required

Every model needs `fromJson()` and `toJson()` methods. Example for StudentModel:

```dart
class StudentModel {
  // ... existing fields ...

  // NEW: From Firestore document
  factory StudentModel.fromJson(String id, Map<String, dynamic> json) {
    return StudentModel(
      id: id,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      profileImage: json['profileImage'] ?? '',
      enrollmentNo: json['enrollmentNo'] ?? '',
      className: json['className'] ?? '',
      section: json['section'] ?? '',
      rollNo: json['rollNo'] ?? 0,
      dateOfBirth: (json['dateOfBirth'] as Timestamp).toDate(),
      gender: json['gender'] ?? '',
      bloodGroup: json['bloodGroup'] ?? '',
      address: json['address'] ?? '',
      fatherName: json['fatherName'] ?? '',
      fatherPhone: json['fatherPhone'] ?? '',
      motherName: json['motherName'] ?? '',
      motherPhone: json['motherPhone'] ?? '',
      guardianName: json['guardianName'] ?? '',
      guardianPhone: json['guardianPhone'] ?? '',
      admissionDate: (json['admissionDate'] as Timestamp).toDate(),
      category: json['category'] ?? 'General',
      status: json['status'] ?? 'Active',
      attendancePercentage: (json['attendancePercentage'] ?? 0).toDouble(),
      totalFees: (json['totalFees'] ?? 0).toDouble(),
      paidFees: (json['paidFees'] ?? 0).toDouble(),
      pendingFees: (json['pendingFees'] ?? 0).toDouble(),
    );
  }

  // NEW: To Firestore document
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'profileImage': profileImage,
      'enrollmentNo': enrollmentNo,
      'className': className,
      'section': section,
      'rollNo': rollNo,
      'dateOfBirth': Timestamp.fromDate(dateOfBirth),
      'gender': gender,
      'bloodGroup': bloodGroup,
      'address': address,
      'fatherName': fatherName,
      'fatherPhone': fatherPhone,
      'motherName': motherName,
      'motherPhone': motherPhone,
      'guardianName': guardianName,
      'guardianPhone': guardianPhone,
      'admissionDate': Timestamp.fromDate(admissionDate),
      'category': category,
      'status': status,
      'attendancePercentage': attendancePercentage,
      'totalFees': totalFees,
      'paidFees': paidFees,
      'pendingFees': pendingFees,
    };
  }
}
```

---

## Firebase Security Rules (FREE Plan — Document-Based Roles)

Since Spark plan has no Cloud Functions, we read roles from Firestore `users` document instead of custom claims.

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {

    // Helper functions — reads role from users/{uid} document
    function isAuth() { return request.auth != null; }
    function getUserData() {
      return get(/databases/$(database)/documents/users/$(request.auth.uid)).data;
    }
    function role() { return getUserData().role; }
    function isAdmin() { return isAuth() && role() == 'admin'; }
    function isTeacher() { return isAuth() && role() == 'teacher'; }
    function isStudent() { return isAuth() && role() == 'student'; }
    function isParent() { return isAuth() && role() == 'parent'; }
    function isOwner(uid) { return isAuth() && request.auth.uid == uid; }

    // NOTE: Each role check costs 1 extra Firestore read (from users doc).
    // This is fine on free tier since we have 50K reads/day.

    // Users — admins manage, users read own
    match /users/{userId} {
      allow read: if isOwner(userId) || isAdmin();
      allow write: if isAdmin();
      allow update: if isOwner(userId)
        && !request.resource.data.diff(resource.data).affectedKeys().hasAny(['role']);
    }

    // Students — admins CRUD, teachers read, students read own
    match /students/{studentId} {
      allow read: if isAdmin() || isTeacher();
      allow read: if isStudent() && resource.data.uid == request.auth.uid;
      allow read: if isParent();
      allow create, update, delete: if isAdmin();
    }

    // Teachers — admins CRUD, teachers read own
    match /teachers/{teacherId} {
      allow read: if isAuth();
      allow create, update, delete: if isAdmin();
    }

    // Attendance — teachers create, admins manage, students/parents read own
    match /attendance/{attendanceId} {
      allow read: if isAdmin() || isTeacher();
      allow read: if isStudent() && resource.data.studentId == request.auth.uid;
      allow read: if isParent();
      allow create, update: if isTeacher();
      allow delete: if isAdmin();
    }

    // Fees — admins CRUD, students/parents read own
    match /fees/{feeId} {
      allow read, write: if isAdmin();
      allow read: if isStudent() && resource.data.studentId == request.auth.uid;
      allow read: if isParent();
    }

    // Exams — admins/teachers manage, all read
    match /exams/{examId} {
      allow read: if isAuth();
      allow write: if isAdmin() || isTeacher();
      match /results/{resultId} {
        allow read: if isAuth();
        allow write: if isAdmin() || isTeacher();
      }
    }

    // Timetables, Events, Announcements — admins manage, all read
    match /{collection}/{docId} {
      allow read: if isAuth()
        && collection in ['timetables', 'events', 'announcements', 'classes'];
      allow write: if isAdmin()
        && collection in ['timetables', 'events', 'announcements', 'classes'];
    }

    // Schools — admins manage, members read
    match /schools/{schoolId} {
      allow read: if isAuth();
      allow write: if isAdmin();
    }
  }
}
```

---

## Firebase Setup Steps (One-Time — FREE Spark Plan)

```bash
# Step 1: Install Firebase CLI
npm install -g firebase-tools

# Step 2: Login to Firebase
firebase login

# Step 3: Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Step 4: Create Firebase project
#   Go to console.firebase.google.com
#   - Create project named "DMS"
#   - Choose FREE Spark plan (default)
#   - Enable Authentication:
#       → Sign-in method → Email/Password (ENABLE)
#       → Sign-in method → Phone (ENABLE)
#       → Sign-in method → Google (ENABLE)
#       → Phone → Add test numbers: +91 1234567890 / OTP: 123456
#   - Create Firestore Database:
#       → Start in TEST MODE (change to production rules later)
#       → Location: asia-south1 (Mumbai) for India
#   - Create Storage bucket:
#       → Default rules (allow read/write if authenticated)

# Step 5: Configure Flutter project
cd d:\dms
flutterfire configure --project=your-project-id
# This auto-generates: lib/firebase_options.dart

# Step 6: Add packages
flutter pub add firebase_core firebase_auth cloud_firestore firebase_storage firebase_messaging firebase_analytics provider image_picker

# Step 7: For Android — add google-services.json (auto-done by flutterfire configure)
# For iOS — add GoogleService-Info.plist (auto-done by flutterfire configure)

# Step 8: Run
flutter run
```

### Important Free Plan Notes
- **DO NOT** enable Blaze plan — Spark is sufficient
- **Phone OTP limit**: 10 verifications/day (use test numbers for development)
- **No Cloud Functions** — all logic stays in Flutter code
- **Firestore location**: Choose closest region (asia-south1 for India) — cannot change later
- **Storage**: 5GB total — compress all images before uploading

---

## Firebase FREE Tier (Spark Plan) — Strict Limits

We are using **ONLY the free Spark plan**. No upgrades.

| Service | Free Limit | Our Usage (500 students) | Safe? |
|---|---|---|---|
| Firestore Reads | 50,000/day | ~5,000-15,000/day | YES |
| Firestore Writes | 20,000/day | ~500-2,000/day | YES |
| Firestore Deletes | 20,000/day | ~50-100/day | YES |
| Firestore Storage | 1 GB | ~200-400 MB | YES |
| Auth Users | Unlimited | ~600 users | YES |
| Phone Auth (OTP) | 10 verifications/day | 5-10/day | TIGHT |
| Cloud Storage | 5 GB | ~1-2 GB (photos) | YES |
| Storage Downloads | 1 GB/day | ~500 MB/day | YES |
| FCM Notifications | Unlimited | Unlimited | YES |
| Cloud Functions | NOT available on Spark | N/A | SKIP |

### Strategies to Stay Within Free Limits

| Strategy | How |
|---|---|
| **Cache aggressively** | Enable Firestore offline persistence — reads from cache don't count |
| **Denormalize data** | Store `studentName` inside fee/attendance docs to avoid extra reads |
| **Batch reads** | Load all students once on app start, keep in memory via Provider |
| **Avoid real-time listeners on large collections** | Use `.get()` instead of `.snapshots()` for reports/lists |
| **Limit OTP usage** | OTP limit is 10/day on free plan — use Email/Password as primary login |
| **Compress images** | Compress photos before uploading to save storage |
| **No Cloud Functions** | Spark plan doesn't support Cloud Functions — do all logic client-side |
| **Use custom claims carefully** | Set roles via Firebase Console manually (no Cloud Functions to automate) |

### OTP Limitation Workaround

Since Firebase free tier only allows **10 phone OTP verifications per day**, do this:
- Make **Email/Password the PRIMARY login method**
- Make OTP **optional / secondary** — show a note: "OTP login is limited, use email for faster access"
- For testing, use Firebase Auth test phone numbers (no SMS sent, no quota used)
- Set test numbers in Firebase Console → Authentication → Phone → Phone numbers for testing

### Role Assignment Without Cloud Functions

Since Cloud Functions are NOT available on Spark plan, set custom claims manually:
- **Option A:** Use Firebase Console → Authentication → Users → Edit user → Custom claims
- **Option B:** Create a simple admin-only screen in the app that writes role to Firestore `users/{uid}/role` field, and read role from Firestore document instead of custom claims
- **Option B is recommended** — simpler, no CLI needed, works on free plan

---

## Timeline & Priority

| Phase | What | Priority |
|---|---|---|
| Phase 1 | Firebase Auth (login, signup, OTP, password reset) | HIGHEST — do first |
| Phase 2 | Students + Teachers (Firestore CRUD) | HIGH — core data |
| Phase 3 | Attendance + Fees (Firestore) | HIGH — daily use features |
| Phase 4 | Exams, Timetable, Events, Announcements | MEDIUM |
| Phase 5 | Storage (photo uploads) + Push Notifications | MEDIUM |
| Phase 6 | Offline support, optimization, security rules | LOWER — polish |

---

## Summary

- **10 Firestore collections** replacing 1 hardcoded MockData file
- **10 repositories** for database operations
- **10 providers** for state management
- **All 10 models** get `fromJson()` / `toJson()` methods
- **Firebase Auth** replaces hardcoded login (Email + OTP + Google)
- **Firebase Storage** replaces online placeholder images
- **FCM** adds real push notifications
- **Existing MockData stays** as offline fallback — no data is deleted
- **Screens update gradually** — one module at a time, no big-bang rewrite

---

---

## Free Plan Capacity — How Many Schools Can This Handle?

| Scenario | Students | Daily Reads | Daily Writes | Fits Free? |
|---|---|---|---|---|
| 1 small tuition center | 50 | ~2,000 | ~200 | YES |
| 1 medium school | 300 | ~10,000 | ~1,000 | YES |
| 1 large school | 500 | ~20,000 | ~2,000 | YES |
| 2-3 small centers | 150 total | ~6,000 | ~600 | YES |
| 1 school + 1 coaching | 600 total | ~25,000 | ~2,500 | YES |
| 1 large college (1000+) | 1000+ | ~40,000+ | ~4,000+ | TIGHT |

**Recommendation:** Free plan comfortably handles 1-3 institutions with up to 500 students total. Beyond that, consider Blaze plan (pay-as-you-go, starts at ~$5/month).

---

*Document Version: 2.0 (Free Plan Optimized)*
*Created: 14 July 2026*
*Plan: Firebase Spark (FREE) Only*
*Status: Planning — Ready for Implementation*
