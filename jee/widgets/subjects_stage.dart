import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notesmedia/features/jee/models/subject_model.dart';
import 'package:notesmedia/features/jee/providers/create_test_provider.dart';
import 'package:notesmedia/utils/constants/colors.dart';

class SubjectsStage extends StatelessWidget {
  final List<Subject> subjects;
  final CreateTestProvider provider;
  final double padding;
  final bool isDarkMode;

   SubjectsStage({
    super.key,
    required this.subjects,
    required this.provider,
    required this.padding,
    required this.isDarkMode,
  });

  final Map<String, Map<String, dynamic>> _subjectUIData = {
    'Physics': {
      'icon':'assets/subjects/Physics.png',
      'iconColor': TColors.physicsBackground,
    },
    'Chemistry': {
      'icon': 'assets/subjects/Chemistr.png',
      'iconColor': TColors.chemistryBackground,
    },
    'Mathematics': {
      'icon': 'assets/subjects/Mathematics.png',
      'iconColor': TColors.mathBackground,
    },
  };

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(padding, 0, padding, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Select your subjects',
            style: GoogleFonts.inter(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? TColors.textPrimary : TColors.black,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Choose at least one subject to continue',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: isDarkMode ? TColors.textSecondary : TColors.textSubtle,
            ),
          ),
          const SizedBox(height: 16),
          ...subjects.map((subject) {
            final isSelected = provider.selectedSubjects.contains(subject.name);
            final uiData = _subjectUIData[subject.name] ?? {};
            return GestureDetector(
              onTap: () => provider.selectSubject(subject.name),
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: isSelected ? TColors.primary : TColors.borderPrimary,
                    width: isSelected ? 3 : 1.5,
                  ),
                  borderRadius: BorderRadius.circular(16),

                  boxShadow: [
                    BoxShadow(
                      color: isSelected
                          ? TColors.primary.withOpacity(0.2)
                          : TColors.black.withOpacity(0.05),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: uiData['iconColor'] ?? TColors.greyLight,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Image.asset(
                        uiData['icon'] ?? '',
                        width: 32,
                        height: 32,
                        errorBuilder: (context, error, stackTrace) => Icon(
                          Icons.subject,
                          color: TColors.textSubtle,
                          size: 32,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        subject.name,
                        style: GoogleFonts.inter(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: isDarkMode ? TColors.textPrimary : TColors.black,
                        ),
                      ),
                    ),
                    if (isSelected)
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: TColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.check,
                          color: TColors.textPrimary,
                          size: 16,
                        ),
                      ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}