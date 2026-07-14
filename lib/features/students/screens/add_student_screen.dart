import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/widgets/custom_app_bar.dart';

class AddStudentScreen extends StatefulWidget {
  const AddStudentScreen({super.key});

  @override
  State<AddStudentScreen> createState() => _AddStudentScreenState();
}

class _AddStudentScreenState extends State<AddStudentScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isSaving = false;

  // Personal Details
  final _nameController = TextEditingController();
  DateTime? _dateOfBirth;
  String? _selectedGender;
  String? _selectedBloodGroup;
  String? _selectedCategory;

  // Contact Details
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();

  // Academic Details
  String? _selectedClass;
  String? _selectedSection;
  final _rollNoController = TextEditingController();

  // Parent Details
  final _fatherNameController = TextEditingController();
  final _fatherPhoneController = TextEditingController();
  final _motherNameController = TextEditingController();
  final _motherPhoneController = TextEditingController();

  // Fee Details
  final _totalFeeController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _rollNoController.dispose();
    _fatherNameController.dispose();
    _fatherPhoneController.dispose();
    _motherNameController.dispose();
    _motherPhoneController.dispose();
    _totalFeeController.dispose();
    super.dispose();
  }

  Future<void> _selectDateOfBirth() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2010, 1, 1),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: Colors.white,
              surface: AppColors.surface,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() => _dateOfBirth = picked);
    }
  }

  void _saveStudent() {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    // Simulate save delay
    Future.delayed(const Duration(milliseconds: 800), () {
      if (!mounted) return;
      setState(() => _isSaving = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle_rounded,
                  color: Colors.white, size: 20),
              const SizedBox(width: 10),
              Text(
                'Student added successfully',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          backgroundColor: AppColors.success,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          margin: const EdgeInsets.all(16),
          duration: const Duration(seconds: 2),
        ),
      );

      Navigator.pop(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: 'Add Student',
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: TextButton(
              onPressed: _isSaving ? null : _saveStudent,
              child: _isSaving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.primary,
                      ),
                    )
                  : Text(
                      'Save',
                      style: AppTextStyles.button.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle('Personal Details'),
              const SizedBox(height: 12),
              _buildPersonalDetailsSection(),
              const SizedBox(height: 24),
              _buildSectionTitle('Contact Details'),
              const SizedBox(height: 12),
              _buildContactDetailsSection(),
              const SizedBox(height: 24),
              _buildSectionTitle('Academic Details'),
              const SizedBox(height: 12),
              _buildAcademicDetailsSection(),
              const SizedBox(height: 24),
              _buildSectionTitle('Parent Details'),
              const SizedBox(height: 12),
              _buildParentDetailsSection(),
              const SizedBox(height: 24),
              _buildSectionTitle('Fee Details'),
              const SizedBox(height: 12),
              _buildFeeDetailsSection(),
              const SizedBox(height: 32),
              _buildSaveButton(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  // ───────────────────────── SECTION TITLE ─────────────────────────

  Widget _buildSectionTitle(String title) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 20,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: AppTextStyles.heading3.copyWith(fontSize: 16),
        ),
      ],
    );
  }

  // ───────────────────────── PERSONAL DETAILS ─────────────────────────

  Widget _buildPersonalDetailsSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildTextField(
            controller: _nameController,
            label: 'Full Name',
            hint: 'Enter student name',
            icon: Icons.person_outline_rounded,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter student name';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          // Date of Birth picker
          InkWell(
            onTap: _selectDateOfBirth,
            borderRadius: BorderRadius.circular(10),
            child: InputDecorator(
              decoration: _inputDecoration(
                'Date of Birth',
                Icons.cake_outlined,
              ),
              child: Text(
                _dateOfBirth != null
                    ? DateFormat('dd MMM yyyy').format(_dateOfBirth!)
                    : 'Select date of birth',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: _dateOfBirth != null
                      ? AppColors.textPrimary
                      : AppColors.textHint,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          _buildDropdown(
            label: 'Gender',
            icon: Icons.wc_outlined,
            value: _selectedGender,
            items: AppConstants.genderOptions,
            onChanged: (value) =>
                setState(() => _selectedGender = value),
            validator: (value) {
              if (value == null) return 'Please select gender';
              return null;
            },
          ),
          const SizedBox(height: 16),
          _buildDropdown(
            label: 'Blood Group',
            icon: Icons.bloodtype_outlined,
            value: _selectedBloodGroup,
            items: AppConstants.bloodGroups,
            onChanged: (value) =>
                setState(() => _selectedBloodGroup = value),
          ),
          const SizedBox(height: 16),
          _buildDropdown(
            label: 'Category',
            icon: Icons.category_outlined,
            value: _selectedCategory,
            items: AppConstants.categories,
            onChanged: (value) =>
                setState(() => _selectedCategory = value),
            validator: (value) {
              if (value == null) return 'Please select category';
              return null;
            },
          ),
        ],
      ),
    );
  }

  // ───────────────────────── CONTACT DETAILS ─────────────────────────

  Widget _buildContactDetailsSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildTextField(
            controller: _emailController,
            label: 'Email',
            hint: 'Enter email address',
            icon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter email';
              }
              if (!value.contains('@') || !value.contains('.')) {
                return 'Please enter a valid email';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          _buildTextField(
            controller: _phoneController,
            label: 'Phone',
            hint: 'Enter phone number',
            icon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter phone number';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          _buildTextField(
            controller: _addressController,
            label: 'Address',
            hint: 'Enter full address',
            icon: Icons.location_on_outlined,
            maxLines: 3,
            keyboardType: TextInputType.multiline,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter address';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  // ───────────────────────── ACADEMIC DETAILS ─────────────────────────

  Widget _buildAcademicDetailsSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildDropdown(
            label: 'Class',
            icon: Icons.class_outlined,
            value: _selectedClass,
            items: AppConstants.classNames,
            onChanged: (value) =>
                setState(() => _selectedClass = value),
            validator: (value) {
              if (value == null) return 'Please select class';
              return null;
            },
          ),
          const SizedBox(height: 16),
          _buildDropdown(
            label: 'Section',
            icon: Icons.grid_view_rounded,
            value: _selectedSection,
            items: AppConstants.sections,
            onChanged: (value) =>
                setState(() => _selectedSection = value),
            validator: (value) {
              if (value == null) return 'Please select section';
              return null;
            },
          ),
          const SizedBox(height: 16),
          _buildTextField(
            controller: _rollNoController,
            label: 'Roll No',
            hint: 'Enter roll number',
            icon: Icons.tag_rounded,
            keyboardType: TextInputType.number,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter roll number';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  // ───────────────────────── PARENT DETAILS ─────────────────────────

  Widget _buildParentDetailsSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildTextField(
            controller: _fatherNameController,
            label: "Father's Name",
            hint: "Enter father's name",
            icon: Icons.person_outline_rounded,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "Please enter father's name";
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          _buildTextField(
            controller: _fatherPhoneController,
            label: "Father's Phone",
            hint: "Enter father's phone",
            icon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "Please enter father's phone";
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          _buildTextField(
            controller: _motherNameController,
            label: "Mother's Name",
            hint: "Enter mother's name",
            icon: Icons.person_outline_rounded,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "Please enter mother's name";
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          _buildTextField(
            controller: _motherPhoneController,
            label: "Mother's Phone",
            hint: "Enter mother's phone",
            icon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
          ),
        ],
      ),
    );
  }

  // ───────────────────────── FEE DETAILS ─────────────────────────

  Widget _buildFeeDetailsSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: _buildTextField(
        controller: _totalFeeController,
        label: 'Total Fee Amount',
        hint: 'Enter total fee amount',
        icon: Icons.currency_rupee_rounded,
        keyboardType: TextInputType.number,
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return 'Please enter fee amount';
          }
          if (double.tryParse(value) == null) {
            return 'Please enter a valid number';
          }
          return null;
        },
      ),
    );
  }

  // ───────────────────────── SAVE BUTTON ─────────────────────────

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: _isSaving ? null : _saveStudent,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 2,
        ),
        child: _isSaving
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: Colors.white,
                ),
              )
            : Text(
                'Save Student',
                style: AppTextStyles.button.copyWith(fontSize: 15),
              ),
      ),
    );
  }

  // ───────────────────────── REUSABLE FIELD BUILDERS ─────────────────────────

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      style: GoogleFonts.poppins(
        fontSize: 14,
        color: AppColors.textPrimary,
      ),
      decoration: _inputDecoration(label, icon).copyWith(
        hintText: hint,
        hintStyle: GoogleFonts.poppins(
          fontSize: 14,
          color: AppColors.textHint,
        ),
      ),
      validator: validator,
    );
  }

  Widget _buildDropdown({
    required String label,
    required IconData icon,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    String? Function(String?)? validator,
  }) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      decoration: _inputDecoration(label, icon),
      style: GoogleFonts.poppins(
        fontSize: 14,
        color: AppColors.textPrimary,
      ),
      dropdownColor: AppColors.surface,
      icon: const Icon(
        Icons.keyboard_arrow_down_rounded,
        color: AppColors.textSecondary,
      ),
      items: items.map((item) {
        return DropdownMenuItem(
          value: item,
          child: Text(item),
        );
      }).toList(),
      onChanged: onChanged,
      validator: validator,
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: GoogleFonts.poppins(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: AppColors.textSecondary,
      ),
      prefixIcon: Icon(
        icon,
        size: 20,
        color: AppColors.primary.withValues(alpha: 0.7),
      ),
      filled: true,
      fillColor: AppColors.background,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.error, width: 1.5),
      ),
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    );
  }
}
