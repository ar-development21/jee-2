import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notesmedia/utils/constants/colors.dart';

class TimeAdjustButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool isDarkMode;

  const TimeAdjustButton({
    super.key,
    required this.label,
    required this.onTap,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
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
          children: [
            Icon(
              label.startsWith('-') ? Icons.remove : Icons.add,
              size: 16,
              color: isDarkMode ? TColors.textSecondary : TColors.textSubtle,
            ),
            const SizedBox(width: 4),
            Text(
              label.replaceAll(RegExp(r'[+-]'), ''),
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isDarkMode ? TColors.textSecondary : TColors.textSubtle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}