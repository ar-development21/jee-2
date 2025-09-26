import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notesmedia/features/jee/models/subject_model.dart';
import 'package:notesmedia/utils/constants/colors.dart';

class ChapterChip extends StatelessWidget {
  final Chapter chapter;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isDarkMode;

  const ChapterChip({
    super.key,
    required this.chapter,
    required this.isSelected,
    required this.onTap,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasLabel = chapter.label != null && chapter.label!.isNotEmpty;

    String? labelText;
    Color labelColor = TColors.textSubtle;
    Color labelBg = TColors.greyLight;

    if (hasLabel) {
      final label = chapter.label!.toLowerCase();
      if (label == 'removed') {
        labelText = 'Removed';
        labelColor = TColors.error;
        labelBg = TColors.error.withOpacity(0.8); // Reduced opacity for subtler background
      } else if (label == 'reduced') {
        labelText = 'Reduced';
        labelColor = TColors.warning.withOpacity(0.9);
        labelBg = TColors.warning.withOpacity(0.5); // Reduced opacity for subtler background
      } else {
        labelText = chapter.label![0].toUpperCase() + chapter.label!.substring(1);
        labelColor = TColors.accent;
        labelBg = TColors.accent.withOpacity(0.1); // Reduced opacity for consistency
      }
    }

    return LayoutBuilder(builder: (context, constraints) {
      final chipWidth = (constraints.maxWidth / 2) - 8;

      return GestureDetector(
        onTap: onTap,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: chipWidth,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: isSelected
                    ? TColors.primary.withOpacity(0.1)
                    : (isDarkMode ? TColors.primaryBackground : TColors.white),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected
                      ? TColors.primary
                      : (isDarkMode ? TColors.borderPrimary : TColors.greyLight),
                  width: isSelected ? 1.5 : 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: TColors.black.withOpacity(0.02),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      chapter.name,
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w500,
                        color: isDarkMode ? TColors.textPrimary : TColors.black,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (isSelected) ...[
                    const SizedBox(width: 8),
                    Icon(Icons.check_circle, color: TColors.primary, size: 20),
                  ],
                ],
              ),
            ),
            SizedBox(height: 60,),

            if (labelText != null)
              Positioned(
                top: -10,
                left: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: labelBg,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: labelColor.withOpacity(0.9), // Reduced opacity for subtler border
                    ),
                  ),
                  child: Text(
                    labelText,
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: labelColor,
                    ),
                  ),
                ),
              ),
          ],
        ),
      );
    });
  }
}