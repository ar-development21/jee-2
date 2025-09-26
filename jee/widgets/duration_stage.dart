import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notesmedia/features/jee/providers/create_test_provider.dart';
import 'package:notesmedia/features/jee/widgets/time_adjust_button.dart';
import 'package:notesmedia/utils/constants/colors.dart';

class DurationStage extends StatelessWidget {
  final CreateTestProvider provider;
  final double padding;
  final bool isDarkMode;

  const DurationStage({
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
            'Set test duration',
            style: GoogleFonts.inter(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? TColors.textPrimary : TColors.black,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Adjust the time according to your needs',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: isDarkMode ? TColors.textSecondary : TColors.textSubtle,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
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
            child: Column(
              children: [
                Text(
                  provider.durationMinutes > 0
                      ? '${provider.durationMinutes} min'
                      : 'Set Duration',
                  style: GoogleFonts.inter(
                    fontSize: 64,
                    fontWeight: FontWeight.bold,
                    color: TColors.primary,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  provider.totalQuestions > 0
                      ? 'Recommended time: ${provider.totalQuestions * 2} minutes'
                      : 'Select questions to see recommended time',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: isDarkMode ? TColors.textSecondary : TColors.textSubtle,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8.0,
                  runSpacing: 8.0,
                  children: [
                    TimeAdjustButton(
                      label: '-10m',
                      onTap: () => provider.adjustTime(-10),
                      isDarkMode: isDarkMode,
                    ),
                    TimeAdjustButton(
                      label: '-5m',
                      onTap: () => provider.adjustTime(-5),
                      isDarkMode: isDarkMode,
                    ),
                    TimeAdjustButton(
                      label: '+5m',
                      onTap: () => provider.adjustTime(5),
                      isDarkMode: isDarkMode,
                    ),
                    TimeAdjustButton(
                      label: '+10m',
                      onTap: () => provider.adjustTime(10),
                      isDarkMode: isDarkMode,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}