import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/color_palette.dart';
import '../../../../generated/l10n/app_localizations.dart';

enum EntryType { gasto, ingreso }

class EntryTypeSheet extends StatelessWidget {
  const EntryTypeSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: palette.textHint,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            l10n.balanceEntryTypeTitle,
            style: GoogleFonts.dmSans(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: palette.gold,
              letterSpacing: 3,
            ),
          ),
          const SizedBox(height: 24),
          _buildOption(
            context,
            type: EntryType.gasto,
            icon: Icons.remove_circle_outline,
            label: l10n.balanceEntryTypeGasto,
            palette: palette,
          ),
          const SizedBox(height: 12),
          _buildOption(
            context,
            type: EntryType.ingreso,
            icon: Icons.add_circle_outline,
            label: l10n.balanceEntryTypeIngreso,
            palette: palette,
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildOption(
    BuildContext context, {
    required EntryType type,
    required IconData icon,
    required String label,
    required ColorPalette palette,
  }) {
    return GestureDetector(
      onTap: () => Navigator.pop(context, type),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: palette.backgroundElevated,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: palette.gold.withValues(alpha: 0.12)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: palette.gold.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: palette.gold, size: 22),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.dmSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: palette.textPrimary,
                ),
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: palette.gold.withValues(alpha: 0.5),
            ),
          ],
        ),
      ),
    );
  }
}
