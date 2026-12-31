import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../l10n/app_localizations.dart';
import '../models/reading_group.dart';
import '../theme/app_theme.dart';

const _kSageGreen = Color(0xFF6B988D);

/// Invitations de club reçues, à accepter ou refuser.
class ClubInvitationsList extends StatelessWidget {
  final List<GroupInvitation> invitations;
  final Set<String> processing;
  final void Function(GroupInvitation invitation, bool accept) onAnswer;

  const ClubInvitationsList({
    super.key,
    required this.invitations,
    required this.processing,
    required this.onAnswer,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      children: [
        for (final inv in invitations)
          Container(
            margin: const EdgeInsets.only(bottom: AppSpace.m),
            padding: const EdgeInsets.all(AppSpace.m),
            decoration: BoxDecoration(
              color: isDark ? AppColors.surfaceDark : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: _kSageGreen.withValues(alpha: 0.5)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l.clubInvitedYou(inv.groupName, inv.inviterName),
                  style: GoogleFonts.dmSans(
                      fontSize: 14, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: AppSpace.s),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: processing.contains(inv.id)
                            ? null
                            : () => onAnswer(inv, true),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _kSageGreen,
                          foregroundColor: Colors.white,
                          elevation: 0,
                        ),
                        child: Text(l.accept),
                      ),
                    ),
                    const SizedBox(width: AppSpace.s),
                    Expanded(
                      child: TextButton(
                        onPressed: processing.contains(inv.id)
                            ? null
                            : () => onAnswer(inv, false),
                        child: Text(l.clubInvitationDecline),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }
}
