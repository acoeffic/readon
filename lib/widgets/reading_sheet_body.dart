import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/reading_sheet.dart';
import '../theme/app_theme.dart';

/// Contenu d'une fiche de lecture, partagé entre la fiche d'un livre et la
/// page de fin de livre.
class ReadingSheetBody extends StatelessWidget {
  final ReadingSheet sheet;

  const ReadingSheetBody({super.key, required this.sheet});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Summary
        if (sheet.summary.isNotEmpty) ...[
          Text(
            sheet.summary,
            style: TextStyle(
              fontSize: 14,
              height: 1.5,
              fontStyle: FontStyle.italic,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
        ],

        // Takeaways
        if (sheet.takeaways.isNotEmpty) ...[
          _subheader(AppLocalizations.of(context).sheetTakeaways, Icons.bookmark_outline),
          const SizedBox(height: 8),
          ...sheet.takeaways.map((t) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• ', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                    Expanded(
                      child: Text(
                        t,
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.4,
                          color: isDark ? Colors.white70 : Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
              )),
          const SizedBox(height: 16),
        ],

        // Themes
        if (sheet.themes.isNotEmpty) ...[
          _subheader(AppLocalizations.of(context).sheetMainThemes, Icons.category_outlined),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: sheet.themes.map((theme) {
              return Tooltip(
                message: theme.description,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Text(
                    theme.title,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          // Theme descriptions
          const SizedBox(height: 8),
          ...sheet.themes.map((theme) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• ', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.4,
                            color: isDark ? Colors.white70 : Colors.black87,
                          ),
                          children: [
                            TextSpan(
                              text: '${theme.title} : ',
                              style: const TextStyle(fontWeight: FontWeight.w600),
                            ),
                            TextSpan(text: theme.description),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              )),
          const SizedBox(height: 16),
        ],

        // Quotes
        if (sheet.quotes.isNotEmpty) ...[
          _subheader(AppLocalizations.of(context).sheetQuotes, Icons.format_quote),
          const SizedBox(height: 8),
          ...sheet.quotes.map((quote) => Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0EDE6),
                  borderRadius: BorderRadius.circular(8),
                  border: const Border(
                    left: BorderSide(
                      color: Color(0xFFD4A54A),
                      width: 3,
                    ),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '« ${quote.text} »',
                      style: const TextStyle(
                        fontSize: 13,
                        fontStyle: FontStyle.italic,
                        height: 1.4,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        if (quote.page != null) ...[
                          Text(
                            'p. ${quote.page}',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey.shade500,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(width: 8),
                        ],
                        Expanded(
                          child: Text(
                            quote.comment,
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              )),
          const SizedBox(height: 8),
        ],

        // Open questions
        if (sheet.readerQuestions.isNotEmpty) ...[
          _subheader(AppLocalizations.of(context).sheetOpenQuestions, Icons.help_outline),
          const SizedBox(height: 8),
          ...sheet.readerQuestions.map((q) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• ', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                    Expanded(
                      child: Text(
                        q,
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.4,
                          color: isDark ? Colors.white70 : Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
              )),
          const SizedBox(height: 16),
        ],

        // Progression
        if (sheet.progression.isNotEmpty) ...[
          _subheader(AppLocalizations.of(context).sheetThoughtProgression, Icons.timeline),
          const SizedBox(height: 8),
          Text(
            sheet.progression,
            style: TextStyle(
              fontSize: 13,
              height: 1.5,
              color: isDark ? Colors.white70 : Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
        ],

        // Synthesis
        if (sheet.synthesis.isNotEmpty) ...[
          _subheader(AppLocalizations.of(context).sheetPersonalSynthesis, Icons.lightbulb_outline),
          const SizedBox(height: 8),
          Text(
            sheet.synthesis,
            style: TextStyle(
              fontSize: 13,
              height: 1.5,
              color: isDark ? Colors.white70 : Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
        ],
      ],
    );
  }

  Widget _subheader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey.shade600),
        const SizedBox(width: 6),
        Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Colors.grey.shade700,
          ),
        ),
      ],
    );
  }
}
