// lib/pages/auth/legal_document_page.dart
// Rendu générique des textes légaux (utilisé pour la version anglaise, cf.
// legal_content_en.dart, généré par tool/gen_legal_en.py).

import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/back_header.dart';
import '../../widgets/constrained_content.dart';

class LegalBlock {
  final String kind; // 'p' | 'h3' | 'ul'
  final String? text;
  final List<String>? items;
  const LegalBlock.p(String this.text)
      : kind = 'p',
        items = null;
  const LegalBlock.h3(String this.text)
      : kind = 'h3',
        items = null;
  const LegalBlock.ul(List<String> this.items)
      : kind = 'ul',
        text = null;
}

class LegalSection {
  final String title;
  final List<LegalBlock> blocks;
  const LegalSection(this.title, this.blocks);
}

class LegalDoc {
  final String subtitle;
  final List<LegalSection> sections;
  const LegalDoc({required this.subtitle, required this.sections});
}

/// Page légale générique. [useAppBar] reproduit l'en-tête des CGU ;
/// sinon on utilise [BackHeader] comme la politique de confidentialité.
class LegalDocumentPage extends StatelessWidget {
  final String title;
  final LegalDoc doc;
  final bool useAppBar;
  final bool requireAcceptance;
  final VoidCallback? onAccept;
  final String? acceptLabel;

  const LegalDocumentPage({
    super.key,
    required this.title,
    required this.doc,
    this.useAppBar = false,
    this.requireAcceptance = false,
    this.onAccept,
    this.acceptLabel,
  });

  @override
  Widget build(BuildContext context) {
    final content = SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpace.l),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            doc.subtitle,
            style: TextStyle(fontSize: 13, color: Colors.grey.shade500),
          ),
          const SizedBox(height: AppSpace.l),
          for (final s in doc.sections) ...[
            Text(
              s.title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: AppSpace.s),
            for (final b in s.blocks) _block(b),
            const SizedBox(height: AppSpace.l),
          ],
          const SizedBox(height: AppSpace.xl),
        ],
      ),
    );

    final showAccept = requireAcceptance && onAccept != null;

    return Scaffold(
      backgroundColor: useAppBar ? Colors.white : AppColors.bgLight,
      appBar: useAppBar
          ? AppBar(
              title: Text(title),
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            )
          : null,
      body: ConstrainedContent(
        child: SafeArea(
          child: Column(
            children: [
              if (!useAppBar)
                Padding(
                  padding: const EdgeInsets.all(AppSpace.l),
                  child: BackHeader(title: title),
                ),
              Expanded(child: content),
              if (showAccept)
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 10,
                        offset: const Offset(0, -2),
                      ),
                    ],
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: onAccept,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        acceptLabel ?? '',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  static const _bodyStyle = TextStyle(
    fontSize: 15,
    color: AppColors.textSecondary,
    height: 1.5,
  );

  Widget _block(LegalBlock b) {
    switch (b.kind) {
      case 'h3':
        return Padding(
          padding: const EdgeInsets.only(top: AppSpace.xs, bottom: AppSpace.xs),
          child: Text(
            b.text!,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        );
      case 'ul':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final item in b.items!)
              Padding(
                padding: const EdgeInsets.only(left: 12, bottom: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('• ', style: _bodyStyle),
                    Expanded(child: _rich(item)),
                  ],
                ),
              ),
            const SizedBox(height: AppSpace.xs),
          ],
        );
      default:
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpace.xs),
          child: _rich(b.text!),
        );
    }
  }

  /// Texte avec **gras** (marqueurs générés par tool/gen_legal_en.py).
  Widget _rich(String text) {
    final parts = text.split('**');
    return Text.rich(
      TextSpan(
        style: _bodyStyle,
        children: [
          for (var i = 0; i < parts.length; i++)
            TextSpan(
              text: parts[i],
              style: i.isOdd
                  ? const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    )
                  : null,
            ),
        ],
      ),
    );
  }
}
