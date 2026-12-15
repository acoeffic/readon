import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../models/book.dart';
import '../../models/reading_session.dart';
import '../../features/wrapped/share/share_format.dart';
import '../../features/wrapped/share/story_share_service.dart';
import '../../services/lexday_sync_service.dart';
import '../../theme/app_theme.dart';
import 'book_finished_share_card.dart';
import '../../services/referral_service.dart';
import 'package:lexday/utils/device_l10n.dart';

// ==========================================================================
// Service
// ==========================================================================

class BookFinishedShareService {
  final _screenshotController = ScreenshotController();

  /// Capture the [BookFinishedShareCard] as a high-res PNG.
  Future<Uint8List?> captureCard({
    required Book book,
    required BookReadingStats stats,
    Uint8List? coverBytes,
    String? readingForLabel,
  }) async {
    final card = BookFinishedShareCard(
      book: book,
      stats: stats,
      coverBytes: coverBytes,
      readingForLabel: readingForLabel,
    );
    return _screenshotController.captureFromWidget(
      card,
      pixelRatio: 3.0,
      delay: const Duration(milliseconds: 200),
    );
  }

  /// Pre-download the book cover image bytes.
  Future<Uint8List?> downloadCover(String? url) async {
    if (url == null || url.isEmpty) return null;
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) return response.bodyBytes;
    } catch (_) {}
    return null;
  }

  /// Build the share text for book completion.
  String buildShareText(Book book, BookReadingStats stats) {
    final author = book.author;
    final titlePart =
        author != null ? '${book.title} de $author' : book.title;

    return '\u{1F4D6} Je viens de terminer $titlePart '
        '\u2014 ${stats.totalPagesRead} pages en '
        '${stats.sessionsCount} sessions de lecture !\n\n'
        'Tu lis quoi en ce moment ? \u{1F440}\n'
        '${ReferralService.shareUrl}';
  }

  /// Execute the share action for a specific [destination].
  Future<void> shareToDestination({
    required Uint8List imageBytes,
    required ShareDestination destination,
    required Book book,
    required BookReadingStats stats,
    Rect? sharePositionOrigin,
  }) async {
    final text = buildShareText(book, stats);

    // Instagram : vrai partage Story (image préchargée en fond). Fallback
    // feuille native si l'app n'est pas installée / non supportée.
    if (destination == ShareDestination.instagram) {
      final result =
          await StoryShareService().shareToInstagramStory(imageBytes);
      if (result == StoryShareResult.shared) return;

      final file = await _saveTempFile(imageBytes, book.id);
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
      final file = await _saveTempFile(imageBytes, book.id);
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
    final file = await _saveTempFile(imageBytes, book.id);
    await Share.shareXFiles(
      [XFile(file.path)],
      text: text,
      sharePositionOrigin: sharePositionOrigin,
    );
  }

  Future<File> _saveTempFile(Uint8List bytes, int bookId) async {
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/lexday_book_finished_$bookId.png');
    await file.writeAsBytes(bytes);
    Future.delayed(const Duration(seconds: 60), () => file.delete().catchError((_) => file));
    return file;
  }
}

// ==========================================================================
// Bottom sheet
// ==========================================================================

/// Shows the book-finished share bottom sheet with card preview + icon grid.
Future<void> showBookFinishedShareSheet({
  required BuildContext context,
  required Book book,
  required BookReadingStats stats,
  String? readingForLabel,
}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _BookFinishedShareSheet(
      book: book,
      stats: stats,
      readingForLabel: readingForLabel,
    ),
  );
}

class _BookFinishedShareSheet extends StatefulWidget {
  final Book book;
  final BookReadingStats stats;
  final String? readingForLabel;

  const _BookFinishedShareSheet({
    required this.book,
    required this.stats,
    this.readingForLabel,
  });

  @override
  State<_BookFinishedShareSheet> createState() =>
      _BookFinishedShareSheetState();
}

class _BookFinishedShareSheetState extends State<_BookFinishedShareSheet> {
  final _service = BookFinishedShareService();
  Uint8List? _capturedImage;
  File? _videoFile;
  bool _isCapturing = true;
  bool _hasVideo = false;
  ShareDestination? _loadingDestination;

  @override
  void initState() {
    super.initState();
    _loadShareAssets();
  }

  Future<void> _loadShareAssets() async {
    // Try to fetch pre-rendered assets from lexday-sync
    try {
      final assets = await ReadonSyncService.getShareAssets(widget.book.id);

      if (assets.hasVideo) {
        // Download the video for sharing
        final videoBytes = await http.get(Uri.parse(assets.videoUrl!));
        if (videoBytes.statusCode == 200 && mounted) {
          final dir = await getTemporaryDirectory();
          final file = File('${dir.path}/lexday_book_${widget.book.id}.mp4');
          await file.writeAsBytes(videoBytes.bodyBytes);
          _videoFile = file;
          _hasVideo = true;
        }
      }

      // NOTE: image pré-rendue serveur désactivée — le rendu lexday-sync
      // renvoie une card avec des placeholders ("Livre inconnu", 5min, 20p)
      // au lieu des vraies infos du livre. On force le fallback local tant
      // que la route GET /api/books/:bookId/share n'est pas corrigée côté
      // lexday-sync.
    } catch (e) {
      debugPrint('lexday-sync getShareAssets fallback: $e');
    }

    // Fallback: capture locally via ScreenshotController
    if (!mounted) return;
    await _capturePreviewFallback();
  }

  Future<void> _capturePreviewFallback() async {
    final coverBytes = await _service.downloadCover(widget.book.coverUrl);
    if (!mounted) return;

    final bytes = await _service.captureCard(
      book: widget.book,
      stats: widget.stats,
      coverBytes: coverBytes,
      readingForLabel: widget.readingForLabel,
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
      // If video is available, share it for native share sheet destinations
      if (_hasVideo && _videoFile != null) {
        final text = _service.buildShareText(widget.book, widget.stats);
        if (destination == ShareDestination.whatsapp ||
            destination == ShareDestination.message ||
            destination == ShareDestination.more) {
          await Share.shareXFiles(
            [XFile(_videoFile!.path)],
            text: text,
            sharePositionOrigin: _shareOrigin(),
          );
          if (!mounted) return;
          Navigator.pop(context);
          return;
        }

        // Instagram : vidéo en fond de Story. Si ça échoue, on retombe sur
        // le partage image ci-dessous.
        if (destination == ShareDestination.instagram) {
          final result = await StoryShareService()
              .shareVideoToInstagramStory(_videoFile!.path);
          if (result == StoryShareResult.shared) {
            if (!mounted) return;
            Navigator.pop(context);
            return;
          }
        }
      }

      // Fallback to image-based sharing
      await _service.shareToDestination(
        imageBytes: _capturedImage!,
        destination: destination,
        book: widget.book,
        stats: widget.stats,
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
      decoration: const BoxDecoration(
        color: Color(0xFF1A1408),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ── Handle ──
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

          // ── Header: Fermer + Title ──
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
                // Invisible balance for centering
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

          // ── Card preview ──
          SizedBox(
            height: 320,
            child: _isCapturing
                ? const Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor:
                          AlwaysStoppedAnimation<Color>(Color(0xFFD4A855)),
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

          // ── "Partager sur" ──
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

          // ── Destination grid ──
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
// Destination icon widget (circular, Strava-like)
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
            // Circular icon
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
            // Label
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
