import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notesmedia/utils/constants/colors.dart';

class QuestionChip extends StatelessWidget {
  final int count;
  final bool isSelected;
  final bool isDarkMode;
  final VoidCallback onTap;

  const QuestionChip({
    super.key,
    required this.count,
    required this.isSelected,
    required this.isDarkMode,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? TColors.primary : (isDarkMode ? TColors.cardBackground : TColors.white),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? TColors.primary
                : (isDarkMode ? TColors.borderPrimary : TColors.grey),
            width: isSelected ? 1.5 : 1,
          ),
          boxShadow: [
            if (isSelected)
              BoxShadow(
                color: TColors.black.withOpacity(0.1),
                spreadRadius: 2,
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),

          ],
        ),


        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '$count Qs',
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isSelected
                    ? TColors.textPrimary
                    : (isDarkMode ? TColors.textSecondary : TColors.black),
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle, color: TColors.textPrimary, size: 20),
          ],
        ),
      ),
    );
  }
}