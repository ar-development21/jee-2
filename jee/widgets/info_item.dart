import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notesmedia/utils/constants/colors.dart';

class InfoItem extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool isDarkMode;

  const InfoItem({
    super.key,
    required this.icon,
    required this.text,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: isDarkMode ? TColors.textSecondary : TColors.textSubtle,
          size: 16,
        ),
        const SizedBox(width: 6),
        Text(
          text,
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: isDarkMode ? TColors.textSecondary : TColors.textSubtle,
          ),
        ),
      ],
    );
  }
}