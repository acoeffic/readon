// lib/pages/profile/upgrade_page.dart
// Page paywall pour s'abonner à LexDay Premium

import 'dart:async' show unawaited;
import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import '../../l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../models/feature_flags.dart';
import '../../models/paywall_result.dart';
import '../../providers/subscription_provider.dart';
import '../../services/subscription_service.dart';
import '../../widgets/constrained_content.dart';
import '../../theme/app_theme.dart';

/// Ordre d'affichage des features dans le tableau comparatif.
/// On exclut flowHistory car il est fusionné avec flowManualFreeze.
const _displayFeatures = [
  // advancedStats retiré : les statistiques sont gratuites depuis le 19/08/2026.
  // Ordre du 23/12/2026 : d'abord ce qui déclenche réellement des essais.
  Feature.kindleAutoSync,
  Feature.shelfScan,
  Feature.storyRecall,
  Feature.ambience,
  Feature.aiChat,
  Feature.aiSummary,
  Feature.readingSheet,
  Feature.customLists,
  Feature.premiumBadges,
  Feature.flowManualFreeze,
  Feature.advancedReactions,
  Feature.customThemes,
];

/// [_displayFeatures] avec la fonction que la personne vient de toucher en tête.
List<Feature> _orderedFeatures(Feature? highlighted) {
  if (!_displayFeatures.contains(highlighted)) return _displayFeatures;
  return [
    highlighted!,
    ..._displayFeatures.where((f) => f != highlighted),
  ];
}

List<String> _freeIncluded(AppLocalizations l) => [
  l.freeIncludedSessions,
  l.freeIncludedLibrary,
  l.freeIncludedStats,
  l.freeIncludedFeed,
  l.freeIncludedGoals,
  l.freeIncludedWrapped,
  l.freeIncludedWidget,
];

class UpgradePage extends StatefulWidget {
  final Feature? highlightedFeature;

  const UpgradePage({super.key, this.highlightedFeature});

  @override
  State<UpgradePage> createState() => _UpgradePageState();
}

class _UpgradePageState extends State<UpgradePage> {
  final SubscriptionService _service = SubscriptionService();
  Offerings? _offerings;
  bool _loading = true;
  bool _purchasing = false;
  bool _restoring = false;
  String? _error;
  bool _annualSelected = true;
  bool _showAllFeatures = false;

  /// Dernière issue non aboutie, rendue à la fermeture pour la mesure.
  PaywallResult _result = PaywallResult.dismissed;

  /// flowHistory est fusionné avec flowManualFreeze dans le tableau.
  Feature? get _highlighted =>
      widget.highlightedFeature == Feature.flowHistory
          ? Feature.flowManualFreeze
          : widget.highlightedFeature;

  @override
  void initState() {
    super.initState();
    _loadOfferings();
  }

  Future<void> _loadOfferings() async {
    try {
      final offerings = await _service.getOfferings();
      if (mounted) {
        setState(() {
          _offerings = offerings;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'cannotLoadOffers';
          _loading = false;
        });
      }
    }
  }

  Package? get _selectedPackage {
    final offering = _offerings?.current;
    if (offering == null) return null;

    if (_annualSelected) {
      return offering.annual ?? offering.availablePackages.firstOrNull;
    } else {
      return offering.monthly ?? offering.availablePackages.firstOrNull;
    }
  }

  Future<void> _purchase() async {
    final package = _selectedPackage;
    if (_purchasing) return;
    if (package == null) {
      // Ne jamais laisser le bouton sans réaction visible : Google Play a
      // signalé ce cas comme un bouton non réactif quand les offerings
      // RevenueCat n'ont pas (encore) été chargées.
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).cannotLoadOffers),
          backgroundColor: AppColors.error,
        ),
      );
      unawaited(_loadOfferings());
      return;
    }

    setState(() => _purchasing = true);

    try {
      final outcome = await _service.purchasePackageWithOutcome(package);
      if (!mounted) return;

      switch (outcome) {
        case PurchaseOutcome.success:
          await context.read<SubscriptionProvider>().onPurchaseCompleted();
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(AppLocalizations.of(context).welcomePremium),
                backgroundColor: Colors.green,
              ),
            );
            Navigator.of(context).pop(PaywallResult(
              PaywallOutcome.purchased,
              productId: package.storeProduct.identifier,
              isTrial: context.read<SubscriptionProvider>().isTrial,
            ));
          }
          break;
        case PurchaseOutcome.cancelled:
          _result = const PaywallResult(PaywallOutcome.cancelled);
          break;
        case PurchaseOutcome.pending:
          _result = const PaywallResult(PaywallOutcome.pending);
          // L'utilisateur a peut-être été débité : on relit le statut au cas où
          // il serait déjà passé, et on explique la suite.
          unawaited(context.read<SubscriptionProvider>().onPurchaseCompleted());
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(AppLocalizations.of(context).purchasePending),
              duration: const Duration(seconds: 8),
            ),
          );
          break;
        case PurchaseOutcome.failed:
          _result = const PaywallResult(PaywallOutcome.failed);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(AppLocalizations.of(context).purchaseFailed),
              backgroundColor: AppColors.error,
            ),
          );
          break;
      }
    } catch (e) {
      debugPrint('Erreur achat: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).purchaseFailed),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _purchasing = false);
    }
  }

  Future<void> _restorePurchases() async {
    if (_restoring) return;
    setState(() => _restoring = true);

    try {
      final success = await _service.restorePurchases();

      if (mounted) {
        if (success) {
          await context.read<SubscriptionProvider>().onPurchaseCompleted();
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(AppLocalizations.of(context).subscriptionRestored),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.of(context)
              .pop(const PaywallResult(PaywallOutcome.restored));
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(AppLocalizations.of(context).noSubscriptionFound),
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).errorGeneric(e.toString())),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _restoring = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return PopScope<PaywallResult>(
      // Tant qu'aucun achat n'a été tenté, retour système normal (geste inclus).
      canPop: _result.outcome == PaywallOutcome.dismissed,
      onPopInvokedWithResult: (didPop, _) {
        // Sinon on rend la même issue que le bouton fermer.
        if (!didPop) Navigator.of(context).pop(_result);
      },
      child: Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: ConstrainedContent(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpace.l,
              vertical: AppSpace.m,
            ),
            child: Column(
              children: [
                // Close button
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () => Navigator.of(context).pop(_result),
                    child: Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.primary.withValues(alpha: 0.08),
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.12),
                        ),
                      ),
                      child: const Icon(
                        Icons.close,
                        size: 16,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: AppSpace.s),

                // Logo
                Container(
                  width: 62,
                  height: 62,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.35),
                        blurRadius: 28,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: SvgPicture.asset(
                      'assets/images/logo_lexday.svg',
                      width: 62,
                      height: 62,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Title
                Text(
                  l.upgradeToLabel,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                Text(
                  l.lexdayPremium,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic,
                        color: AppColors.primary,
                      ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 8),

                Text(
                  l.unlockPotential,
                  style: TextStyle(
                    fontSize: 13,
                    color: onSurface.withValues(alpha: 0.5),
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 22),

                // Section divider
                _SectionDivider(label: l.whatPremiumUnlocks, isDark: isDark),

                const SizedBox(height: 14),

                // Comparison table
                _buildComparisonTable(isDark, onSurface),

                // Show more/less
                if (_displayFeatures.length > 5)
                  GestureDetector(
                    onTap: () =>
                        setState(() => _showAllFeatures = !_showAllFeatures),
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            const Color(0xFFD4A54A),
                            const Color(0xFFE8C876),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFD4A54A).withValues(alpha: 0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _showAllFeatures
                                ? l.seeLess
                                : l.moreFeatures(_displayFeatures.length - 5),
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 6),
                          AnimatedRotation(
                            turns: _showAllFeatures ? 0.5 : 0,
                            duration: const Duration(milliseconds: 200),
                            child: const Icon(
                              Icons.keyboard_arrow_down,
                              size: 20,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                const SizedBox(height: 16),

                // Free tier reminder
                _buildFreeTierReminder(isDark, onSurface),

                const SizedBox(height: 22),

                // Plan section
                _SectionDivider(label: l.choosePlan, isDark: isDark),

                const SizedBox(height: 14),

                // Plan cards
                if (_loading)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 32),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (_error != null) ...[
                  // Fallback: offerings failed to load (sandbox/TF hiccup).
                  // Show static plans so reviewers/users always see pricing.
                  // Sur Android, jamais de prix/devise en dur : un prix en euros
                  // affiché à un utilisateur d'une autre devise viole la
                  // Subscriptions policy de Google Play.
                  if (Platform.isIOS)
                    _buildStaticFallbackPlans(isDark, onSurface),
                  const SizedBox(height: 10),
                  Center(
                    child: Text(
                      l.cannotLoadOffers,
                      style: TextStyle(
                        color: AppColors.error,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  if (!Platform.isIOS) ...[
                    const SizedBox(height: 10),
                    Center(
                      child: TextButton(
                        onPressed: () {
                          setState(() {
                            _error = null;
                            _loading = true;
                          });
                          _loadOfferings();
                        },
                        child: Text(l.retry),
                      ),
                    ),
                  ],
                  const SizedBox(height: 10),
                  _buildSubscriptionTermsBlock(onSurface),
                ] else ...[
                  _buildPlanCards(isDark, onSurface),

                  const SizedBox(height: AppSpace.l),

                  // CTA
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [AppColors.primary, Color(0xFF5C8377)],
                        ),
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.35),
                            blurRadius: 20,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: _purchasing ? null : _purchase,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: _purchasing
                            ? const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : Text(
                                _annualSelected
                                    ? l.startFreeTrial
                                    : l.subscribe,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                      ),
                    ),
                  ),

                  const SizedBox(height: AppSpace.m),

                  // Subtitle
                  Text(
                    _annualSelected
                        ? l.freeTrialInfo
                        : l.monthlyBillingInfo,
                    style: TextStyle(
                      fontSize: 11,
                      color: onSurface.withValues(alpha: 0.35),
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: AppSpace.s),

                  // Restore
                  GestureDetector(
                    onTap: _restoring ? null : _restorePurchases,
                    child: _restoring
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(
                            l.restorePurchases,
                            style: TextStyle(
                              fontSize: 12,
                              color: onSurface.withValues(alpha: 0.35),
                              decoration: TextDecoration.underline,
                              decorationColor: onSurface.withValues(alpha: 0.2),
                            ),
                          ),
                  ),

                  const SizedBox(height: 14),

                  // Subscription terms block (Apple compliance)
                  _buildSubscriptionTermsBlock(onSurface),

                  const SizedBox(height: AppSpace.l),
                ],
              ],
            ),
          ),
        ),
      ),
      ),
    );
  }

  Widget _buildComparisonTable(bool isDark, Color onSurface) {
    final l = AppLocalizations.of(context);
    final ordered = _orderedFeatures(_highlighted);
    final features =
        _showAllFeatures ? ordered : ordered.take(5).toList();
    final cardColor = isDark ? AppColors.surfaceDark : Colors.white;
    final altRowColor = isDark
        ? Colors.white.withValues(alpha: 0.02)
        : AppColors.primary.withValues(alpha: 0.02);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.1),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: isDark ? 0.08 : 0.06),
              border: Border(
                bottom: BorderSide(
                  color: AppColors.primary.withValues(alpha: 0.08),
                ),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l.featureHeader,
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                      color: onSurface.withValues(alpha: 0.4),
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
                SizedBox(
                  width: 68,
                  child: Text(
                    l.freeHeader,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                      color: onSurface.withValues(alpha: 0.3),
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
                SizedBox(
                  width: 88,
                  child: Text(
                    l.premiumHeader,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Rows
          ...features.asMap().entries.map((entry) {
            final i = entry.key;
            final feature = entry.value;
            final isHighlighted = feature == _highlighted;

            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
              decoration: BoxDecoration(
                color: isHighlighted
                    ? AppColors.primary.withValues(alpha: 0.1)
                    : (i.isEven ? cardColor : altRowColor),
                border: i < features.length - 1
                    ? Border(
                        bottom: BorderSide(
                          color: AppColors.primary.withValues(alpha: 0.06),
                        ),
                      )
                    : null,
              ),
              child: Row(
                children: [
                  // Feature name with icon
                  Expanded(
                    child: Row(
                      children: [
                        Icon(
                          FeatureFlags.icon(feature),
                          size: 16,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            FeatureFlags.title(feature, l),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: onSurface,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Free
                  SizedBox(
                    width: 68,
                    child: Text(
                      FeatureFlags.freeDescription(feature, l),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 10.5,
                        color: onSurface.withValues(alpha: 0.4),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  // Premium
                  SizedBox(
                    width: 88,
                    child: Text(
                      FeatureFlags.premiumDescription(feature, l),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 10.5,
                        color: Color(0xFF3D5E53),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildFreeTierReminder(bool isDark, Color onSurface) {
    final l = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: AppColors.primary.withValues(alpha: isDark ? 0.05 : 0.04),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.15),
          // Dash not available in Flutter borders, using normal thin border
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.alreadyFree,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: onSurface.withValues(alpha: 0.4),
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: _freeIncluded(l)
                .map((item) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: AppColors.primary
                            .withValues(alpha: isDark ? 0.1 : 0.08),
                      ),
                      child: Text(
                        '✓ $item',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w500,
                          color: isDark
                              ? AppColors.primary
                              : const Color(0xFF3D5E53),
                        ),
                      ),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanCards(bool isDark, Color onSurface) {
    final l = AppLocalizations.of(context);
    final offering = _offerings?.current;
    final annual = offering?.annual;
    final monthly = offering?.monthly;

    // Calcul du prix mensuel équivalent pour l'annuel, formaté dans la
    // vraie devise du produit (jamais de symbole ni de séparateur en dur).
    String? annualMonthlyPrice;
    String? savingsPercent;
    if (annual != null && monthly != null) {
      final monthlyAmount = monthly.storeProduct.price;
      final annualMonthly = annual.storeProduct.price / 12;
      annualMonthlyPrice = _formatCurrency(
        annualMonthly,
        annual.storeProduct.currencyCode,
      );
      final savings =
          ((1 - annualMonthly / monthlyAmount) * 100).round();
      if (savings > 0) savingsPercent = l.savingsPercent(savings);
    }

    return Column(
      children: [
        // Annual
        if (annual != null)
          _PlanCard(
            title: l.annual,
            isSelected: _annualSelected,
            onTap: () => setState(() => _annualSelected = true),
            isDark: isDark,
            onSurface: onSurface,
            isRecommended: true,
            recommendedLabel: l.recommended,
            trialBadge: l.trialBadge,
            mainPrice: annualMonthlyPrice ?? annual.storeProduct.priceString,
            mainPeriod: l.perMonth,
            subtitle: l.thenPerYear(annual.storeProduct.priceString),
            savingsLabel: savingsPercent,
          ),

        const SizedBox(height: 10),

        // Monthly
        if (monthly != null)
          _PlanCard(
            title: l.monthly,
            isSelected: !_annualSelected,
            onTap: () => setState(() => _annualSelected = false),
            isDark: isDark,
            onSurface: onSurface,
            mainPrice: monthly.storeProduct.priceString,
            mainPeriod: l.perMonth,
            subtitle: l.noCommitment,
          ),
      ],
    );
  }

  /// Static fallback shown when RevenueCat offerings fail to load.
  /// Prices are App Store Connect configuration truth-of-record, displayed
  /// here verbatim so the paywall never appears priceless to reviewers.
  Widget _buildStaticFallbackPlans(bool isDark, Color onSurface) {
    final l = AppLocalizations.of(context);
    return Column(
      children: [
        _PlanCard(
          title: l.annual,
          isSelected: _annualSelected,
          onTap: () => setState(() => _annualSelected = true),
          isDark: isDark,
          onSurface: onSurface,
          isRecommended: true,
          recommendedLabel: l.recommended,
          mainPrice: '3,33 €',
          mainPeriod: l.perMonth,
          subtitle: l.thenPerYear('39,99 €'),
        ),
        const SizedBox(height: 10),
        _PlanCard(
          title: l.monthly,
          isSelected: !_annualSelected,
          onTap: () => setState(() => _annualSelected = false),
          isDark: isDark,
          onSurface: onSurface,
          mainPrice: '3,99 €',
          mainPeriod: l.perMonth,
          subtitle: l.noCommitment,
        ),
      ],
    );
  }

  /// Formate un montant dans la devise réelle du produit, avec la langue de
  /// l'app (même rendu partout : cartes de plan et mentions légales).
  String _formatCurrency(double amount, String currencyCode) {
    try {
      return NumberFormat.simpleCurrency(
        locale: Localizations.localeOf(context).toString(),
        name: currencyCode,
      ).format(amount);
    } catch (_) {
      return '${amount.toStringAsFixed(2)} $currencyCode';
    }
  }

  /// Nom du store affiché dans les mentions légales d'abonnement : ne
  /// doit JAMAIS être en dur sur "App Store", sinon l'app expose une
  /// mention iOS aux utilisateurs Android (violation Google Play
  /// "Subscriptions policy" constatée le 23/09/2026).
  String get _storeName => Platform.isIOS ? 'App Store' : 'Google Play';

  /// Construit le texte de termes d'abonnement avec les prix dynamiques
  /// fournis par RevenueCat (priceString = format localisé "$3.99" ou
  /// "3,99 €" selon la région du compte du store). Le texte suit la
  /// langue courante de l'app (au lieu d'être toujours en français) et
  /// le nom du store suit la plateforme (App Store / Google Play), pour
  /// rester conforme aux règles d'abonnement des deux stores.
  String _buildTermsText() {
    final offering = _offerings?.current;
    final annual = offering?.annual;
    final monthly = offering?.monthly;
    final store = _storeName;
    final lang = Localizations.localeOf(context).languageCode;

    // Android : jamais de prix en dur (devise inconnue) — sans offre
    // chargée, on n'affiche pas de montant.
    if (!Platform.isIOS && (_annualSelected ? annual : monthly) == null) {
      return '';
    }

    if (_annualSelected) {
      // Prix annuel + équivalent mensuel calculé localement, toujours
      // formaté dans la devise réelle du produit (jamais une devise
      // supposée en dur, source du signalement "Currency differences").
      String annualPrice = '39,99 €';
      String monthlyEquivalent = '3,33 €';
      if (annual != null) {
        annualPrice = annual.storeProduct.priceString;
        final m = annual.storeProduct.price / 12;
        monthlyEquivalent =
            _formatCurrency(m, annual.storeProduct.currencyCode);
      }
      switch (lang) {
        case 'en':
          return 'LexDay Premium — annual subscription at $annualPrice/year '
              '(≈ $monthlyEquivalent/month).\n'
              '7-day free trial. Auto-renews until cancelled in $store '
              'settings, at least 24 hours before the end of the current '
              'period.';
        case 'es':
          return 'LexDay Premium: suscripción anual de $annualPrice/año '
              '(≈ $monthlyEquivalent/mes).\n'
              'Prueba gratuita de 7 días. Se renueva automáticamente hasta '
              'que se cancele en los ajustes de $store, al menos 24 horas '
              'antes de que finalice el periodo actual.';
        case 'de':
          return 'LexDay Premium – Jahresabo für $annualPrice/Jahr '
              '(≈ $monthlyEquivalent/Monat).\n'
              '7 Tage kostenlos testen. Verlängert sich automatisch, bis es in '
              'den $store-Einstellungen gekündigt wird, mindestens 24 Stunden '
              'vor Ablauf des aktuellen Zeitraums.';
        case 'it':
          return 'LexDay Premium — abbonamento annuale a $annualPrice/anno '
              '(≈ $monthlyEquivalent/mese).\n'
              'Prova gratuita di 7 giorni. Si rinnova automaticamente fino '
              'alla disdetta nelle impostazioni di $store, almeno 24 ore '
              'prima della fine del periodo in corso.';
        case 'pt':
          return 'LexDay Premium — assinatura anual por $annualPrice/ano '
              '(≈ $monthlyEquivalent/mês).\n'
              'Teste gratuito de 7 dias. Renova automaticamente até ser '
              'cancelada nas configurações da $store, pelo menos 24 horas '
              'antes do fim do período atual.';
        default:
          return 'LexDay Premium — abonnement annuel à $annualPrice/an '
              '(≈ $monthlyEquivalent/mois).\n'
              'Essai gratuit de 7 jours. Renouvellement automatique jusqu\'à '
              'annulation dans les réglages $store, au moins 24 h avant '
              'la fin de la période en cours.';
      }
    }

    String monthlyPrice = '3,99 €';
    if (monthly != null) {
      monthlyPrice = monthly.storeProduct.priceString;
    }
    switch (lang) {
      case 'en':
        return 'LexDay Premium — monthly subscription at '
            '$monthlyPrice/month. Auto-renews until cancelled in $store '
            'settings, at least 24 hours before the end of the current '
            'period.';
      case 'es':
        return 'LexDay Premium: suscripción mensual de $monthlyPrice/mes. '
            'Se renueva automáticamente hasta que se cancele en los '
            'ajustes de $store, al menos 24 horas antes de que finalice '
            'el periodo actual.';
      case 'de':
        return 'LexDay Premium – Monatsabo für $monthlyPrice/Monat. '
            'Verlängert sich automatisch, bis es in den $store-Einstellungen '
            'gekündigt wird, mindestens 24 Stunden vor Ablauf des aktuellen '
            'Zeitraums.';
      case 'it':
        return 'LexDay Premium — abbonamento mensile a $monthlyPrice/mese. '
            'Si rinnova automaticamente fino alla disdetta nelle impostazioni '
            'di $store, almeno 24 ore prima della fine del periodo in corso.';
      case 'pt':
        return 'LexDay Premium — assinatura mensal por $monthlyPrice/mês. '
            'Renova automaticamente até ser cancelada nas configurações da '
            '$store, pelo menos 24 horas antes do fim do período atual.';
      default:
        return 'LexDay Premium — abonnement mensuel à $monthlyPrice/mois. '
            'Renouvellement automatique jusqu\'à annulation dans les '
            'réglages $store, au moins 24 h avant la fin de la '
            'période en cours.';
    }
  }

  /// Apple-compliant subscription terms block :
  /// subscription title, duration, price with unit, auto-renew disclosure,
  /// and functional links to Terms of Use (EULA) + Privacy Policy.
  Widget _buildSubscriptionTermsBlock(Color onSurface) {
    final l = AppLocalizations.of(context);
    final textStyle = TextStyle(
      fontSize: 12,
      color: onSurface.withValues(alpha: 0.6),
      height: 1.45,
    );
    final linkStyle = TextStyle(
      fontSize: 12,
      color: onSurface.withValues(alpha: 0.85),
      fontWeight: FontWeight.w600,
      decoration: TextDecoration.underline,
      height: 1.45,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          _buildTermsText(),
          textAlign: TextAlign.center,
          style: textStyle,
        ),
        const SizedBox(height: 12),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 14,
          runSpacing: 6,
          children: [
            GestureDetector(
              onTap: () => launchUrl(
                Uri.parse('https://www.lexday.fr/conditions-abonnement.html'),
                mode: LaunchMode.externalApplication,
              ),
              child: Text(l.termsOfUse, style: linkStyle),
            ),
            GestureDetector(
              onTap: () => launchUrl(
                Uri.parse(
                  Localizations.localeOf(context).languageCode == 'fr'
                      ? 'https://www.lexday.fr/privacy.html'
                      : 'https://www.lexday.fr/en/privacy.html',
                ),
                mode: LaunchMode.externalApplication,
              ),
              child: Text(l.privacyPolicy, style: linkStyle),
            ),
          ],
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Section divider
// ---------------------------------------------------------------------------

class _SectionDivider extends StatelessWidget {
  final String label;
  final bool isDark;

  const _SectionDivider({required this.label, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final lineColor = isDark
        ? Colors.white.withValues(alpha: 0.08)
        : AppColors.primary.withValues(alpha: 0.2);
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.transparent, lineColor],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            label.toUpperCase(),
            style: TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
              color: Theme.of(context)
                  .colorScheme
                  .onSurface
                  .withValues(alpha: 0.4),
            ),
          ),
        ),
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [lineColor, Colors.transparent],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Plan card
// ---------------------------------------------------------------------------

class _PlanCard extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isDark;
  final Color onSurface;
  final bool isRecommended;
  final String? recommendedLabel;
  final String? trialBadge;
  final String mainPrice;
  final String mainPeriod;
  final String? subtitle;
  final String? savingsLabel;

  const _PlanCard({
    required this.title,
    required this.isSelected,
    required this.onTap,
    required this.isDark,
    required this.onSurface,
    this.isRecommended = false,
    this.recommendedLabel,
    this.trialBadge,
    required this.mainPrice,
    required this.mainPeriod,
    this.subtitle,
    this.savingsLabel,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(
              18,
              isRecommended ? 22 : 18,
              18,
              18,
            ),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primary.withValues(alpha: isDark ? 0.12 : 0.06)
                  : (isDark ? AppColors.surfaceDark : Colors.white),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected
                    ? AppColors.primary
                    : AppColors.primary.withValues(alpha: 0.15),
                width: isSelected ? 2 : 1,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.15),
                        blurRadius: 16,
                        offset: const Offset(0, 4),
                      )
                    ]
                  : [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.03),
                        blurRadius: 4,
                        offset: const Offset(0, 1),
                      )
                    ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: onSurface,
                        ),
                      ),
                      const SizedBox(height: 4),
                      if (trialBadge != null)
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primary
                                    .withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                trialBadge!,
                                style: const TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF3D5E53),
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            if (subtitle != null)
                              Text(
                                subtitle!,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: onSurface.withValues(alpha: 0.45),
                                ),
                              ),
                          ],
                        )
                      else if (subtitle != null)
                        Text(
                          subtitle!,
                          style: TextStyle(
                            fontSize: 11,
                            color: onSurface.withValues(alpha: 0.45),
                          ),
                        ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          mainPrice,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: onSurface,
                          ),
                        ),
                        Text(
                          mainPeriod,
                          style: TextStyle(
                            fontSize: 11,
                            color: onSurface.withValues(alpha: 0.45),
                          ),
                        ),
                      ],
                    ),
                    if (savingsLabel != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          savingsLabel!,
                          style: const TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF3D5E53),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          // Recommended badge
          if (isRecommended)
            Positioned(
              top: -10,
              left: 18,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, Color(0xFF5C8377)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.35),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Text(
                  recommendedLabel ?? '✦ Recommended',
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          // Radio indicator
          Positioned(
            top: isRecommended ? 22 : 18,
            right: 18,
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.primary.withValues(alpha: 0.25),
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primary,
                        ),
                      ),
                    )
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}
