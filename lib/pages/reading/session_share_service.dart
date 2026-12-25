import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../models/reading_session.dart';
import '../../features/wrapped/share/share_format.dart';
import '../../features/wrapped/share/story_share_service.dart';
import '../../theme/app_theme.dart';
import 'session_share_card.dart';
import '../../services/referral_service.dart';
import 'package:lexday/utils/device_l10n.dart';

// ==========================================================================
// Service
// ==========================================================================

/// Handles screenshot capture and per-destination sharing of a session card.
class SessionShareService {
  final _screenshotController = ScreenshotController();

  /// Pre-download the book cover image bytes.
  Future<Uint8List?> downloadCover(String? url) async {
    if (url == null || url.isEmpty) return null;
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) return response.bodyBytes;
    } catch (_) {}
    return null;
  }

  /// Capture the [SessionShareCard] as a high-res PNG.
  Future<Uint8List?> captureCard({
    required ReadingSession session,
    required String bookTitle,
    required String? bookAuthor,
    Uint8List? coverBytes,
    int? totalPages,
    int streak = 0,
    required ShareFormat format,
    String? readingForLabel,
  }) async {
    final card = SessionShareCard(
      session: session,
      bookTitle: bookTitle,
      bookAuthor: bookAuthor,
      coverBytes: coverBytes,
      totalPages: totalPages,
      streak: streak,
      format: format,
      readingForLabel: readingForLabel,
    );
    return _screenshotController.captureFromWidget(
      card,
      pixelRatio: 3.0,
      delay: const Duration(milliseconds: 200),
    );
  }

  /// Execute the share action for a specific [destination].
  Future<void> shareToDestination({
    required Uint8List imageBytes,
    required ShareDestination destination,
    required ReadingSession session,
    Rect? sharePositionOrigin,
  }) async {
    final text =
        'Je viens de lire ${session.pagesRead} pages \uD83D\uDCDA #LexDay\n${ReferralService.shareUrl}';

    // Instagram : vrai partage Story (image préchargée en fond). Fallback
    // feuille native si l'app n'est pas installée / non supportée.
    if (destination == ShareDestination.instagram) {
      final result =
          await StoryShareService().shareToInstagramStory(imageBytes);
      if (result == StoryShareResult.shared) return;

      final file = await _saveTempFile(imageBytes, session.id);
      await Share.shareXFiles(
        [XFile(file.path)],
        text: text,
        sharePositionOrigin: sharePositionOrigin,
      );
      return;
    }

    // Destinations that go directly to the native share sheet
    if (destination == ShareDestination.whatsapp ||
        destination == ShareDestination.message ||
        destination == ShareDestination.more) {
      final file = await _saveTempFile(imageBytes, session.id);
      await Share.shareXFiles(
        [XFile(file.path)],
        text: text,
        sharePositionOrigin: sharePositionOrigin,
      );
      return;
    }

    // Toutes les autres destinations : feuille de partage native AVEC l'image.
    // On n'ouvre plus l'app via un simple scheme (qui n'attache pas l'image et
    // laissait l'utilisateur devant une app vide).
    final file = await _saveTempFile(imageBytes, session.id);
    await Share.shareXFiles(
      [XFile(file.path)],
      text: text,
      sharePositionOrigin: sharePositionOrigin,
    );
  }

  /// Save the share card image directly to the device photo gallery.
  /// Same approach as the monthly wrapped share (ImageGallerySaverPlus) —
  /// no share sheet involved.
  Future<void> saveToGallery(Uint8List bytes, String sessionId) async {
    final result = await ImageGallerySaverPlus.saveImage(
      bytes,
      quality: 100,
      name: 'lexday_session_$sessionId',
    );
    final ok = result != null && (result['isSuccess'] == true);
    if (!ok) {
      throw Exception('Gallery save failed: $result');
    }
  }

  Future<File> _saveTempFile(Uint8List bytes, String sessionId) async {
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/lexday_session_$sessionId.png');
    await file.writeAsBytes(bytes);
    Future.delayed(const Duration(seconds: 60), () => file.delete().catchError((_) => file));
    return file;
  }
}

// ==========================================================================
// Bottom sheet
// ==========================================================================

/// Shows the session share bottom sheet with card preview + icon grid.
Future<void> showSessionShareSheet({
  required BuildContext context,
  required ReadingSession session,
  required String bookTitle,
  required String? bookAuthor,
  String? coverUrl,
  int? totalPages,
  int streak = 0,
}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _SessionShareSheet(
      session: session,
      bookTitle: bookTitle,
      bookAuthor: bookAuthor,
      coverUrl: coverUrl,
      totalPages: totalPages,
      streak: streak,
    ),
  );
}

class _SessionShareSheet extends StatefulWidget {
  final ReadingSession session;
  final String bookTitle;
  final String? bookAuthor;
  final String? coverUrl;
  final int? totalPages;
  final int streak;

  const _SessionShareSheet({
    required this.session,
    required this.bookTitle,
    required this.bookAuthor,
    this.coverUrl,
    this.totalPages,
    this.streak = 0,
  });

  @override
  State<_SessionShareSheet> createState() => _SessionShareSheetState();
}

class _SessionShareSheetState extends State<_SessionShareSheet> {
  final _service = SessionShareService();
  Uint8List? _capturedImage;
  bool _isCapturing = true;
  ShareDestination? _loadingDestination;

  @override
  void initState() {
    super.initState();
    _capturePreview();
  }

  Future<void> _capturePreview() async {
    final coverBytes = await _service.downloadCover(widget.coverUrl);
    if (!mounted) return;

    final bytes = await _service.captureCard(
      session: widget.session,
      bookTitle: widget.bookTitle,
      bookAuthor: widget.bookAuthor,
      coverBytes: coverBytes,
      totalPages: widget.totalPages,
      streak: widget.streak,
      format: ShareFormat.story,
    );
    if (!mounted) return;
    setState(() {
      _capturedImage = bytes;
      _isCapturing = false;
    });
  }

  Rect? _shareOrigin() {
    final box = context.findRenderObject() as RenderBox?;
    if (box == null) return null;
    return box.localToGlobal(Offset.zero) & box.size;
  }

  Future<void> _onDestinationTap(ShareDestination destination) async {
    HapticFeedback.selectionClick();
    if (_loadingDestination != null || _capturedImage == null) return;
    setState(() => _loadingDestination = destination);

    try {
      await _service.shareToDestination(
        imageBytes: _capturedImage!,
        destination: destination,
        session: widget.session,
        sharePositionOrigin: _shareOrigin(),
      );

      if (!mounted) return;
      Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        setState(() => _loadingDestination = null);
        _showSnackBar(deviceL10n().errorGeneric(e.toString()));
      }
    }
  }

  void _showSnackBar(String message) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.primary.withValues(alpha: 0.9),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0A1F1A),
        borderRadius:
            const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 16),

          // Header: Fermer + Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Text(
                    'Fermer',
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 14,
                      color: Colors.white.withValues(alpha: 0.6),
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  'Partager',
                  style: GoogleFonts.libreBaskerville(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const Spacer(),
                Opacity(
                  opacity: 0,
                  child: Text(
                    'Fermer',
                    style: GoogleFonts.jetBrainsMono(fontSize: 14),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Card preview
          SizedBox(
            height: 320,
            child: _isCapturing
                ? const Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor:
                          AlwaysStoppedAnimation<Color>(AppColors.primary),
                    ),
                  )
                : _capturedImage != null
                    ? Center(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.4),
                                blurRadius: 30,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.memory(
                              _capturedImage!,
                              height: 320,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      )
                    : Center(
                        child: Text(
                          'Erreur',
                          style: GoogleFonts.jetBrainsMono(
                            color: Colors.white.withValues(alpha: 0.4),
                          ),
                        ),
                      ),
          ),
          const SizedBox(height: 24),

          // "Partager sur"
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'Partager sur',
                style: GoogleFonts.libreBaskerville(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Destination grid
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Wrap(
              spacing: 16,
              runSpacing: 16,
              children: ShareDestination.values.map((dest) {
                return _DestinationIcon(
                  destination: dest,
                  isLoading: _loadingDestination == dest,
                  enabled: _loadingDestination == null && !_isCapturing,
                  onTap: () => _onDestinationTap(dest),
                );
              }).toList(),
            ),
          ),

          SizedBox(height: bottomPadding + 24),
        ],
      ),
    );
  }
}

// ==========================================================================
// Destination icon widget
// ==========================================================================

class _DestinationIcon extends StatelessWidget {
  final ShareDestination destination;
  final bool isLoading;
  final bool enabled;
  final VoidCallback onTap;

  const _DestinationIcon({
    required this.destination,
    required this.isLoading,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: SizedBox(
        width: 72,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: destination.brandColor,
              ),
              child: isLoading
                  ? const Padding(
                      padding: EdgeInsets.all(16),
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor:
                            AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : Center(
                      child: Icon(
                        destination.iconData,
                        size: 24,
                        color: Colors.white,
                      ),
                    ),
            ),
            const SizedBox(height: 6),
            Text(
              destination.label,
              style: GoogleFonts.jetBrainsMono(
                fontSize: 10,
                color: Colors.white.withValues(alpha: 0.6),
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
