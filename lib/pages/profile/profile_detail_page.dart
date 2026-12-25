import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../theme/app_theme.dart';
import '../../widgets/constrained_content.dart';
import '../../widgets/cached_profile_avatar.dart';
import '../friends/friends_page.dart';
import '../books/user_books_page.dart';
import 'settings_page.dart';
import '../../features/wrapped/monthly/monthly_wrapped_screen.dart';
import '../../features/wrapped/monthly/monthly_wrapped_data.dart';
import '../../features/wrapped/yearly/yearly_wrapped_screen.dart';
import '../../features/badges/widgets/anniversary_debug_page.dart';
import '../../features/badges/widgets/books_badge_debug_page.dart';
import '../../services/lexday_sync_service.dart';
import '../../services/wrapped_banner_service.dart';
import 'package:lexday/l10n/app_localizations.dart';

class ProfileDetailPage extends StatefulWidget {
  const ProfileDetailPage({super.key});

  @override
  State<ProfileDetailPage> createState() => _ProfileDetailPageState();
}

class _ProfileDetailPageState extends State<ProfileDetailPage> {
  final supabase = Supabase.instance.client;
  String _userName = 'Utilisateur';
  String? _avatarUrl;
  String _motivatedSince = '';

  @override
  void initState() {
    super.initState();
    _loadUserInfo();
  }

  Future<void> _loadUserInfo() async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) return;

      final profile = await supabase
          .from('profiles')
          .select('display_name, avatar_url')
          .eq('id', user.id)
          .maybeSingle();

      final displayName = profile?['display_name'] as String?;
      final avatarUrl = profile?['avatar_url'] as String?;

      setState(() {
        _userName = displayName ?? user.email?.split('@').first ?? 'Utilisateur';
        _avatarUrl = avatarUrl;
        _motivatedSince = _getMotivatedSince(DateTime.parse(user.createdAt));
      });
    } catch (e) {
      debugPrint('Erreur _loadUserInfo: $e');
    }
  }

  String _getMotivatedSince(DateTime createdAt) {
    final now = DateTime.now();
    final difference = now.difference(createdAt);

    final l = AppLocalizations.of(context);
    if (difference.inDays < 7) {
      final d = difference.inDays;
      return l.motivatedSince(d == 1 ? l.durDaysOne : l.durDaysMany(d));
    } else if (difference.inDays < 30) {
      final weeks = (difference.inDays / 7).floor();
      return l.motivatedSince(
          weeks == 1 ? l.durWeeksOne : l.durWeeksMany(weeks));
    } else if (difference.inDays < 365) {
      final months = (difference.inDays / 30).floor();
      return l.motivatedSince(l.durMonths(months));
    } else {
      final years = (difference.inDays / 365).floor();
      final months = ((difference.inDays % 365) / 30).floor();
      final yearsText = years == 1 ? l.durYearsOne : l.durYearsMany(years);
      if (months > 0) {
        return l.motivatedSince(l.durAnd(yearsText, l.durMonths(months)));
      }
      return l.motivatedSince(yearsText);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () async {
              await Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SettingsPage()),
              );
              _loadUserInfo();
            },
          ),
        ],
      ),
      body: ConstrainedContent(
        child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpace.l),
        child: Column(
          children: [
            // Avatar
            CachedProfileAvatar(
              imageUrl: _avatarUrl,
              userName: _userName,
              radius: 50,
              backgroundColor: Theme.of(context).brightness == Brightness.dark
                  ? AppColors.accentDark
                  : AppColors.accentLight,
              textColor: AppColors.primary,
              fontSize: 42,
            ),
            const SizedBox(height: AppSpace.m),

            // Username
            Text(
              _userName,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: AppSpace.xs),

            // Motivated since
            Text(
              _motivatedSince.isEmpty
                  ? AppLocalizations.of(context).motivatedReader
                  : _motivatedSince,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.6),
                    fontStyle: FontStyle.italic,
                  ),
            ),

            const SizedBox(height: AppSpace.xl),

            // Navigation buttons
            _navButton(
              context,
              label: AppLocalizations.of(context).myFriends,
              icon: Icons.people_outline,
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const FriendsPage()),
              ),
            ),

            const SizedBox(height: AppSpace.m),

            _navButton(
              context,
              label: AppLocalizations.of(context).myLibraryTab,
              icon: Icons.library_books_outlined,
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const UserBooksPage()),
              ),
            ),

            // ── Debug-only buttons (tree-shaked en release grâce à kDebugMode) ──
            if (kDebugMode) ...[
              const SizedBox(height: AppSpace.m),
              _navButton(
                context,
                label: 'Monthly Wrapped (demo)',
                icon: Icons.calendar_month_outlined,
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => MonthlyWrappedScreen(
                      month: 10,
                      year: 2025,
                      demoData: MonthlyWrappedData.demo(),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpace.m),
              _navButton(
                context,
                label: 'Monthly Wrapped (mois dernier — vraies données)',
                icon: Icons.calendar_today_outlined,
                onPressed: () {
                  // Calcule le mois précédent (la notif arrive le 1er pour le mois N-1).
                  final now = DateTime.now();
                  final prev = DateTime(now.year, now.month - 1, 1);
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => MonthlyWrappedScreen(
                        month: prev.month,
                        year: prev.year,
                        // pas de demoData → fetch Supabase réel
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: AppSpace.m),
              _navButton(
                context,
                label: 'Tester la bannière Wrapped dans le feed',
                icon: Icons.notifications_active_outlined,
                onPressed: () async {
                  final now = DateTime.now();
                  final prev = DateTime(now.year, now.month - 1, 1);
                  await WrappedBannerService().setPending(
                    month: prev.month,
                    year: prev.year,
                  );
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Bannière armée pour ${prev.month}/${prev.year}. Va dans le feed pour la voir.',
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: AppSpace.m),
              _navButton(
                context,
                label: 'Test Render Serveur (Mars 2026)',
                icon: Icons.video_camera_back_outlined,
                onPressed: () async {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Lancement du rendu serveur...')),
                  );
                  try {
                    await ReadonSyncService.renderMonthlyWrapped(3, 2026);
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Rendu lancé ! Vérification en cours...')),
                    );
                    // Poll every 5s for up to 2 minutes
                    for (int i = 0; i < 24; i++) {
                      await Future.delayed(const Duration(seconds: 5));
                      final assets = await ReadonSyncService.getMonthlyWrappedShareAssets(3, 2026);
                      if (assets.status == 'done') {
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Vidéo prête ! ${assets.videoUrl}'),
                            duration: const Duration(seconds: 10),
                          ),
                        );
                        return;
                      } else if (assets.status == 'error') {
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Erreur lors du rendu')),
                        );
                        return;
                      }
                    }
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Timeout — le rendu prend trop de temps')),
                    );
                  } catch (e) {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(AppLocalizations.of(context).errorGeneric(e.toString()))),
                    );
                  }
                },
              ),
              const SizedBox(height: AppSpace.m),
              _navButton(
                context,
                label: 'Test Badges Anniversaire',
                icon: Icons.bug_report_outlined,
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const AnniversaryDebugPage(),
                  ),
                ),
              ),
              const SizedBox(height: AppSpace.m),
              _navButton(
                context,
                label: 'Test Badges Livres',
                icon: Icons.bug_report_outlined,
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const BooksBadgeDebugPage(),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
      ),
    );
  }

  Widget _navButton(BuildContext context,
      {required String label, IconData? icon, required VoidCallback onPressed}) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        icon: icon != null
            ? Icon(icon, color: AppColors.primary)
            : const SizedBox(),
        label: Text(label,
            style:
                const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary),
          padding: const EdgeInsets.symmetric(vertical: AppSpace.m),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.l)),
        ),
        onPressed: onPressed,
      ),
    );
  }
}
