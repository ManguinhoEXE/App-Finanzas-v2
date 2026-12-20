import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

class MonthSelector extends StatelessWidget {
  final String monthName;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  const MonthSelector({
    super.key,
    required this.monthName,
    required this.onPrevious,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: onPrevious,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: palette.navArrowBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.chevron_left, color: palette.navArrowIcon, size: 20),
          ),
        ),
        const SizedBox(width: 16),
        Text(
          monthName.toUpperCase(),
          style: GoogleFonts.dmSans(
            fontSize: 13,
            fontWeight: FontWeight.w800,
            color: palette.textPrimary,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(width: 16),
        GestureDetector(
          onTap: onNext,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: palette.navArrowBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.chevron_right, color: palette.navArrowIcon, size: 20),
          ),
        ),
      ],
    );
  }
}
