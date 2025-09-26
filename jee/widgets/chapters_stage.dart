import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notesmedia/features/jee/models/subject_model.dart';
import 'package:notesmedia/features/jee/providers/create_test_provider.dart';
import 'package:notesmedia/features/jee/widgets/chapter_chip.dart';
import 'package:notesmedia/utils/constants/colors.dart';
import 'package:notesmedia/utils/constants/image_strings.dart';

class ChaptersStage extends StatelessWidget {
  final List<Subject> allSubjects;
  final CreateTestProvider provider;
  final double padding;
  final bool isDarkMode;

  const ChaptersStage({
    super.key,
    required this.allSubjects,
    required this.provider,
    required this.padding,
    required this.isDarkMode,
  });

  // Get subject icon using direct TImages constants
  String _getSubjectIcon(String subjectName) {
    switch (subjectName) {
      case 'Physics':
        return 'assets/subjects/Physics.png';
      case 'Chemistry':
        return 'assets/subjects/Chemistr.png';
      case 'Mathematics':
        return 'assets/subjects/Mathematics.png';
      default:
        return 'assets/subjects/Physics.png';
    }
  }

  Color _getSubjectColor(String subjectName) {
    switch (subjectName) {
      case 'Physics':
        return TColors.physicsBackground;
      case 'Chemistry':
        return TColors.chemistryBackground;
      case 'Mathematics':
        return TColors.mathBackground;
      default:
        return TColors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectedSubjectDetails = allSubjects
        .where((subject) => provider.selectedSubjects.contains(subject.name))
        .toList();

    // Show message if no subjects selected
    if (selectedSubjectDetails.isEmpty) {
      return SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(padding, 0, padding, 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.menu_book_outlined,
              size: 64,
              color: TColors.textSubtle,
            ),
            const SizedBox(height: 16),
            Text(
              'No subjects selected',
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: isDarkMode ? TColors.textPrimary : TColors.black,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Please select subjects in the previous step to choose chapters',
              style: GoogleFonts.inter(
                fontSize: 14,
                color: isDarkMode ? TColors.textSecondary : TColors.textSubtle,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(padding, 0, padding, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Select chapters',
            style: GoogleFonts.inter(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? TColors.textPrimary : TColors.black,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Choose chapters from each selected subject (at least 1 per subject)',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: isDarkMode ? TColors.textSecondary : TColors.textSubtle,
            ),
          ),
          const SizedBox(height: 16),
          ...selectedSubjectDetails.map((subject) {
            final totalSelected = provider.selectedChapters[subject.name]?.values.fold(
              0,
                  (sum, list) => sum + list.length,
            ) ??
                0;
            final bool isExpanded = provider.subjectExpansionState[subject.name] ?? false;
            final totalChapters = subject.units.fold(0, (sum, unit) => sum + unit.chapters.length);
            final completionPercentage = totalChapters > 0 ? (totalSelected / totalChapters * 100).round() : 0;

            return Container(
              margin: const EdgeInsets.only(bottom: 24),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDarkMode ? TColors.primaryBackground : TColors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isDarkMode ? TColors.borderPrimary : TColors.greyLight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: TColors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  /// Subject Header
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: _getSubjectColor(subject.name).withOpacity(0.1),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(
                            _getSubjectIcon(subject.name),
                            width: 18,
                            height: 18,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) => Container(
                              width: 18,
                              height: 18,
                              decoration: BoxDecoration(
                                color: _getSubjectColor(subject.name).withOpacity(0.3),
                                borderRadius: BorderRadius.circular(9),
                              ),
                              child: Icon(
                                Icons.image_not_supported,
                                color: TColors.textSubtle,
                                size: 12,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    subject.name,
                                    style: GoogleFonts.inter(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: isDarkMode ? TColors.textPrimary : TColors.black,
                                    ),
                                  ),
                                ),
                                // Completion indicator
                                if (totalChapters > 0)
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: completionPercentage == 100
                                          ? TColors.success.withOpacity(0.1)
                                          : TColors.primary.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      '$completionPercentage%',
                                      style: GoogleFonts.inter(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: completionPercentage == 100
                                            ? TColors.success
                                            : TColors.primary,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            Text(
                              '$totalSelected / $totalChapters chapters selected',
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                color: isDarkMode ? TColors.textSecondary : TColors.textSubtle,
                              ),
                            ),
                          ],
                        ),
                      ),
                      TextButton(
                        onPressed: () => provider.toggleSubjectExpansion(subject.name),
                        child: Text(
                          isExpanded ? 'HIDE' : 'SHOW',
                          style: GoogleFonts.inter(
                            color: TColors.accent,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  // Content
                  AnimatedCrossFade(
                    duration: const Duration(milliseconds: 300),
                    firstChild: const SizedBox.shrink(),
                    secondChild: Column(

                      children: [
                        const SizedBox(height: 16),
                        Divider(color: TColors.borderPrimary),
                        const SizedBox(height: 16),
                        ...subject.units.map((unit) {
                          final selectedInUnit = provider.selectedChapters[subject.name]?[unit.name]?.length ?? 0;
                          final totalInUnit = unit.chapters.length;
                          final bool isUnitSelected = provider.isUnitFullySelected(subject.name, unit);

                          return ExpansionTile(
                            initiallyExpanded: false,
                            tilePadding: EdgeInsets.zero,
                            title: Row(
                              children: [
                                Checkbox(
                                  value: isUnitSelected,
                                  onChanged: (bool? value) {
                                    if (value != null) {
                                      provider.toggleUnit(subject.name, unit.name, value);
                                    }
                                  },
                                  activeColor: TColors.primary,
                                  checkColor: TColors.textPrimary,
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        unit.name,
                                        style: GoogleFonts.inter(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: isDarkMode ? TColors.textPrimary : TColors.black,
                                        ),
                                      ),
                                      Text(
                                        '$selectedInUnit/$totalInUnit chapters',
                                        style: GoogleFonts.inter(
                                          fontSize: 13,
                                          color: isDarkMode ? TColors.textSecondary : TColors.textSubtle,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            children: [
                              Padding(
                                padding: const EdgeInsets.fromLTRB(0, 20, 0, 16),
                                child: Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: unit.chapters.map((chapter) {
                                    final isSelected = provider.selectedChapters[subject.name]?[unit.name]
                                        ?.contains(chapter.name) ??
                                        false;
                                    return ChapterChip(
                                      chapter: chapter,
                                      isSelected: isSelected,
                                      onTap: () => provider.toggleChapter(
                                        subject.name,
                                        unit.name,
                                        chapter.name,
                                        !isSelected,
                                      ),
                                      isDarkMode: isDarkMode,
                                    );
                                  }).toList(),
                                ),
                              ),
                            ],
                          );
                        }),
                      ],
                    ),
                    crossFadeState: isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}