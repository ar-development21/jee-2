import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notesmedia/features/jee/providers/create_test_provider.dart';
import 'package:notesmedia/features/jee/widgets/info_item.dart';
import 'package:notesmedia/features/jee/widgets/subject_preview_pill.dart';
import 'package:notesmedia/utils/constants/colors.dart';

class BottomNavBar extends StatelessWidget {
  final double padding;
  final bool isDarkMode;
  final CreateTestProvider provider;
  final BuildContext context;
  final VoidCallback onPrevious;
  final Function(BuildContext, CreateTestProvider) onNext;
  final int currentStage;

  const BottomNavBar({
    super.key,
    required this.padding,
    required this.isDarkMode,
    required this.provider,
    required this.context,
    required this.onPrevious,
    required this.onNext,
    required this.currentStage,
  });

  bool _showNextButton() {
    switch (currentStage) {
      case 1:
        return provider.selectedSubjects.isNotEmpty;
      case 2:
        return provider.selectedQuestionCount != null;
      case 3:
        return provider.durationMinutes > 0;
      case 4:
        return provider.hasChaptersForAllSelectedSubjects;
      default:
        return false;
    }
  }

  bool _isCreateTestDisabled() {
    return currentStage == 4 && !provider.hasChaptersForAllSelectedSubjects;
  }

  void _showChaptersAlert(BuildContext context) {
    final subjectsWithoutChapters = provider.getSubjectsWithoutChapters();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: isDarkMode ? TColors.primaryBackground : TColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Row(
            children: [
              Icon(
                Icons.warning_amber_rounded,
                color: TColors.primary,
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Select Chapters',
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: isDarkMode ? TColors.textPrimary : TColors.black,
                  ),
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Please select at least one chapter for the following subjects to create the test:',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: isDarkMode ? TColors.textSecondary : TColors.grey,
                ),
              ),
              const SizedBox(height: 16),
              if (subjectsWithoutChapters.isEmpty)
                Text(
                  'No subjects need chapters. This dialog should not appear.',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: TColors.primary.withOpacity(0.7),
                  ),
                )
              else ...[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: TColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: TColors.primary.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: subjectsWithoutChapters
                        .map((subject) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: TColors.primary.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: TColors.primary.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        subject,
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: TColors.primary,
                        ),
                      ),
                    ))
                        .toList(),
                  ),
                ),
              ],
              const SizedBox(height: 8),
              Text(
                'Tap Previous to go back and select chapters for these subjects.',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: isDarkMode ? TColors.textSecondary : TColors.grey,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              style: TextButton.styleFrom(
                foregroundColor: TColors.primary,
              ),
              child: Text(
                'Got it',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: TColors.primary,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (provider.selectedSubjects.isEmpty && currentStage != 1) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: EdgeInsets.fromLTRB(
        padding,
        padding,
        padding,
        padding + MediaQuery.of(context).viewPadding.bottom,
      ),
      decoration: BoxDecoration(
        color: isDarkMode ? TColors.primaryBackground : TColors.white,
        boxShadow: [
          BoxShadow(
            color: isDarkMode ? TColors.black.withOpacity(0.1) : TColors.greyLight.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Show preview only if we have meaningful data
          if (provider.selectedSubjects.isNotEmpty) ...[
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Test Preview',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: isDarkMode ? TColors.textPrimary : TColors.black,
                      ),
                    ),
                    Row(
                      children: [
                        if (provider.totalQuestions > 0)
                          InfoItem(
                            icon: Icons.help_outline,
                            text: '${provider.totalQuestions} Qs',
                            isDarkMode: isDarkMode,
                          ),
                        if (provider.totalQuestions > 0 && provider.durationMinutes > 0)
                          const SizedBox(width: 16),
                        if (provider.durationMinutes > 0)
                          InfoItem(
                            icon: Icons.timer_outlined,
                            isDarkMode: isDarkMode,
                            text: '${provider.durationMinutes} Mins',
                          ),
                        if (currentStage == 4 && provider.totalSelectedChapters > 0)
                          ...[
                            if (provider.totalQuestions > 0 || provider.durationMinutes > 0)
                              const SizedBox(width: 16),
                            InfoItem(
                              icon: Icons.menu_book,
                              text: '${provider.totalSelectedChapters} Chapters',
                              isDarkMode: isDarkMode,
                            ),
                          ],
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: provider.selectedSubjects
                      .map(
                        (subject) => SubjectPreviewPill(
                      subjectName: subject,
                      isDarkMode: isDarkMode,
                    ),
                  )
                      .toList(),
                ),
              ],
            ),
            const SizedBox(height: 16),
          ],
          // Button Row
          Row(
            children: [
              // Previous Button
              if (currentStage != 1) ...[
                Expanded(
                  child: OutlinedButton(
                    onPressed: onPrevious,
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(
                        color: TColors.primary,
                        width: 1.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.arrow_back,
                          color: TColors.primary,
                          size: 16,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Previous',
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: TColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
              ],

              // Next/Create Test Button (Enabled)
              if (_showNextButton() && !_isCreateTestDisabled())
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => onNext(context, provider),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: TColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          currentStage == 4 ? 'Create Test' : 'Next',
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: TColors.textPrimary,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(
                          currentStage == 4 ? Icons.check_circle : Icons.arrow_forward,
                          size: 16,
                          color: TColors.textPrimary,
                        ),
                      ],
                    ),
                  ),
                ),

              // Disabled Create Test Button (Outlined style when chapters missing)
              if (_isCreateTestDisabled())
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _showChaptersAlert(context),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(
                        color: TColors.primary,
                        width: 1.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.menu_book_outlined,
                          color: isDarkMode ? TColors.textPrimary : TColors.darkGrey,
                          size: 16,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Select Chapters',
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: isDarkMode ? TColors.textPrimary : TColors.darkGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}