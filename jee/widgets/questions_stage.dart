import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notesmedia/features/jee/providers/create_test_provider.dart';
import 'package:notesmedia/features/jee/widgets/question_chip.dart';
import 'package:notesmedia/utils/constants/colors.dart';

class QuestionsStage extends StatelessWidget {
  final CreateTestProvider provider;
  final double padding;
  final bool isDarkMode;

  const QuestionsStage({
    super.key,
    required this.provider,
    required this.padding,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(padding, 0, padding, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Choose number of Qs per subject',
            style: GoogleFonts.inter(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? TColors.textPrimary : TColors.black,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Select one option',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: isDarkMode ? TColors.textSecondary : TColors.textSubtle,
            ),
          ),
          const SizedBox(height: 24),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 2.5,
            children: [5, 10, 15, 20, 25, 30].map((num) {
              return QuestionChip(
                count: num,
                isSelected: provider.isQuestionCountSelected(num),
                onTap: () {
                  provider.selectQuestionCount(num);
                },
                isDarkMode: isDarkMode,
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          if (provider.totalQuestions > 0)
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isDarkMode ? TColors.cardBackground : TColors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: TColors.black.withOpacity(0.1),
                      spreadRadius: 2,
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                  border: isDarkMode ? Border.all(color: TColors.borderPrimary) : null,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.help_outline,
                      color: TColors.primary,
                      size: 16,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Total Questions: ${provider.totalQuestions}',
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: isDarkMode ? TColors.textPrimary : TColors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}