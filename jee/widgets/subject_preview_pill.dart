import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notesmedia/utils/constants/colors.dart';
import 'package:notesmedia/utils/constants/image_strings.dart';

class SubjectPreviewPill extends StatelessWidget {
  final String subjectName;
  final bool isDarkMode;

   SubjectPreviewPill({
    super.key,
    required this.subjectName,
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
    final uiData = _subjectUIData[subjectName] ?? {};
    final iconUrl = uiData['icon'] as String? ?? '';
    final iconColor = uiData['iconColor'] as Color? ??
        Color(subjectName.hashCode | 0xFF000000).withOpacity(1.0);

    return Container(
      padding: const EdgeInsets.only(left: 6, right: 12, top: 6, bottom: 6),
      decoration: BoxDecoration(
        color: isDarkMode ? TColors.darkGrey : TColors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 12,
            backgroundColor: iconColor,
            child: Image.asset(
              iconUrl,
              width: 14,
              height: 14,
              errorBuilder: (context, error, stackTrace) =>
                  Icon(Icons.science, size: 14, color: TColors.textSubtle),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            subjectName.length > 4 ? '${subjectName.substring(0, 4)}..' : subjectName,
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: isDarkMode ? TColors.textPrimary : TColors.black,
            ),
          ),
        ],
      ),
    );
  }
}