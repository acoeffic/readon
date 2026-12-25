import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../l10n/app_localizations.dart';
import '../../theme/app_theme.dart';
import '../../models/reading_group.dart';
import '../../services/groups_service.dart';
import '../../widgets/cached_profile_avatar.dart';
import '../../widgets/constrained_content.dart';

const _kSageGreen = Color(0xFF6B988D);

class GroupMembersPage extends StatefulWidget {
  final String groupId;
  final bool isAdmin;

  const GroupMembersPage({
    super.key,
    required this.groupId,
    required this.isAdmin,
  });

  @override
  State<GroupMembersPage> createState() => _GroupMembersPageState();
}

class _GroupMembersPageState extends State<GroupMembersPage> {
  final GroupsService _groupsService = GroupsService();
  final supabase = Supabase.instance.client;

  List<GroupMember> _members = [];
  List<GroupJoinRequest> _joinRequests = [];
  bool _isLoading = true;
  bool _isLoadingRequests = true;

  @override
  void initState() {
    super.initState();
    _loadMembers();
    if (widget.isAdmin) _loadJoinRequests();
  }

  Future<void> _loadMembers() async {
    setState(() => _isLoading = true);
    try {
      final members = await _groupsService.getGroupMembers(widget.groupId);
      setState(() {
        _members = members;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).errorGeneric(e.toString()))),
        );
      }
    }
  }

  Future<void> _loadJoinRequests() async {
    setState(() => _isLoadingRequests = true);
    try {
      final requests = await _groupsService.getJoinRequests(widget.groupId);
      if (mounted) {
        setState(() {
          _joinRequests = requests;
          _isLoadingRequests = false;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _isLoadingRequests = false);
    }
  }

  Future<void> _respondToJoinRequest(GroupJoinRequest request, bool accept) async {
    final l = AppLocalizations.of(context);
    try {
      await _groupsService.respondToJoinRequest(
        requestId: request.id,
        accept: accept,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(accept
                ? l.joinRequestAccepted(request.displayName)
                : l.joinRequestRejected(request.displayName)),
            backgroundColor: accept ? Colors.green : Colors.orange,
          ),
        );
        _loadJoinRequests();
        if (accept) _loadMembers();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).errorGeneric(e.toString()))),
        );
      }
    }
  }

  Future<void> _inviteFriend() async {
    final l = AppLocalizations.of(context);
    // Get current user's friends
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return;

    try {
      // Fetch friends using RPC
      final friendsData = await supabase
          .rpc('get_friends', params: {'uid': userId});

      final friends = (friendsData as List).map((f) => {
        'id': f['id'] as String,
        'name': f['display_name'] as String? ?? f['email'] as String,
      }).toList();

      // Filter out friends who are already members
      final memberIds = _members.map((m) => m.userId).toSet();
      final availableFriends = friends.where((f) => !memberIds.contains(f['id'])).toList();

      if (availableFriends.isEmpty) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l.allFriendsInGroup),
            ),
          );
        }
        return;
      }

      // Show friend selection dialog
      if (!mounted) return;
      final selectedFriend = await showDialog<Map<String, dynamic>>(
        context: context,
        builder: (ctx) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.l),
          ),
          title: Text(l.inviteFriend),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: availableFriends.length,
              itemBuilder: (context, index) {
                final friend = availableFriends[index];
                return ListTile(
                  title: Text(friend['name'] as String),
                  onTap: () => Navigator.of(ctx).pop(friend),
                );
              },
            ),
          ),
        ),
      );

      if (selectedFriend == null) return;

      // Send invitation
      await _groupsService.inviteUser(
        groupId: widget.groupId,
        inviteeId: selectedFriend['id'] as String,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).invitationSent(selectedFriend['name'] as String)),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).errorGeneric(e.toString()))),
        );
      }
    }
  }

  Future<void> _updateMemberRole(GroupMember member, String newRole) async {
    try {
      await _groupsService.updateMemberRole(
        groupId: widget.groupId,
        userId: member.userId,
        role: newRole,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).roleUpdated(member.displayName)),
            backgroundColor: Colors.green,
          ),
        );
      }

      _loadMembers();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).errorGeneric(e.toString()))),
        );
      }
    }
  }

  Future<void> _removeMember(GroupMember member) async {
    final l = AppLocalizations.of(context);
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.l),
        ),
        title: Text(l.removeFromGroupTitle),
        content: Text(l.removeFromGroupMessage(member.displayName)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(
              l.removeButton,
              style: const TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    try {
      await _groupsService.removeMember(
        groupId: widget.groupId,
        userId: member.userId,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).memberRemoved(member.displayName)),
            backgroundColor: Colors.orange,
          ),
        );
      }

      _loadMembers();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).errorGeneric(e.toString()))),
        );
      }
    }
  }

  void _showMemberOptions(GroupMember member) {
    if (!widget.isAdmin) return;

    final l = AppLocalizations.of(context);
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.l + 6)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(AppSpace.m, AppSpace.s, AppSpace.m, AppSpace.m),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: AppSpace.m),
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpace.s),
                child: Row(
                  children: [
                    CachedProfileAvatar(
                      imageUrl: member.userAvatar,
                      userName: member.displayName,
                      radius: 20,
                      backgroundColor: _kSageGreen.withValues(alpha: 0.15),
                      textColor: _kSageGreen,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        member.displayName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.dmSans(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 16),
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.m),
                ),
                leading: const Icon(Icons.shield_outlined, color: _kSageGreen),
                title: Text(member.isAdmin ? l.demoteToMember : l.promoteAdmin),
                onTap: () {
                  Navigator.pop(ctx);
                  _updateMemberRole(
                    member,
                    member.isAdmin ? 'member' : 'admin',
                  );
                },
              ),
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.m),
                ),
                leading: const Icon(Icons.person_remove_rounded, color: AppColors.error),
                title: Text(
                  l.removeFromGroup,
                  style: const TextStyle(color: AppColors.error),
                ),
                onTap: () {
                  Navigator.pop(ctx);
                  _removeMember(member);
                },
              ),
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.m),
                ),
                leading: const Icon(Icons.close_rounded),
                title: Text(l.cancel),
                onTap: () => Navigator.pop(ctx),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ───────────────────────── Design helpers ─────────────────────────

  bool get _isDark => Theme.of(context).brightness == Brightness.dark;
  Color get _cardColor => _isDark ? AppColors.surfaceDark : Colors.white;
  Color get _mutedText =>
      _isDark ? AppColors.textSecondaryDark : AppColors.textSecondary;
  Color get _titleText =>
      _isDark ? AppColors.textPrimaryDark : const Color(0xFF1F2A28);

  List<BoxShadow> get _softShadow => _isDark
      ? const []
      : [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ];

  BoxDecoration _cardDecoration({Color? borderColor}) => BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(AppRadius.l),
        boxShadow: _softShadow,
        border: borderColor != null
            ? Border.all(color: borderColor)
            : (_isDark ? Border.all(color: AppColors.borderDark) : null),
      );

  /// Admins d'abord, puis par ancienneté dans le groupe.
  List<GroupMember> get _sortedMembers {
    final list = [..._members];
    list.sort((a, b) {
      if (a.isAdmin != b.isAdmin) return a.isAdmin ? -1 : 1;
      return a.joinedAt.compareTo(b.joinedAt);
    });
    return list;
  }

  String _memberSinceLabel(AppLocalizations l, DateTime joinedAt) {
    final days = DateTime.now().difference(joinedAt).inDays;
    if (days < 7) return l.memberSinceDays(days < 1 ? 1 : days);
    if (days < 30) return l.memberSinceWeeks(days ~/ 7);
    if (days < 365) return l.memberSinceMonths(days ~/ 30);
    return l.memberSinceYears(days ~/ 365);
  }

  Widget _pill({
    required String label,
    required Color color,
    IconData? icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: _isDark ? 0.22 : 0.14),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: color),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: GoogleFonts.dmSans(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(AppLocalizations l) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpace.m,
        AppSpace.s,
        AppSpace.m,
        AppSpace.m,
      ),
      child: Row(
        children: [
          _HeaderButton(
            icon: Icons.arrow_back_rounded,
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            onTap: () => Navigator.of(context).pop(),
          ),
          Expanded(
            child: Center(
              child: Text(
                l.membersCount(_members.length),
                style: GoogleFonts.dmSans(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3,
                  color: _titleText,
                ),
              ),
            ),
          ),
          if (widget.isAdmin)
            _HeaderButton(
              icon: Icons.person_add_alt_1_rounded,
              tooltip: l.inviteFriend,
              filled: true,
              onTap: _inviteFriend,
            )
          else
            const SizedBox(width: 44),
        ],
      ),
    );
  }

  Widget _buildAvatar({
    required String? url,
    required String name,
    required bool highlighted,
    double radius = 26,
  }) {
    return Container(
      padding: const EdgeInsets.all(2.5),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: highlighted
              ? _kSageGreen
              : (_isDark ? AppColors.borderDark : AppColors.border),
          width: highlighted ? 2 : 1,
        ),
      ),
      child: CachedProfileAvatar(
        imageUrl: url,
        userName: name,
        radius: radius,
        backgroundColor: _kSageGreen.withValues(alpha: 0.15),
        textColor: _kSageGreen,
      ),
    );
  }

  Widget _buildMemberCard(GroupMember member, AppLocalizations l, int index) {
    final isCurrentUser = member.userId == supabase.auth.currentUser?.id;
    final canManage = widget.isAdmin && !isCurrentUser;

    return _FadeSlideIn(
      key: ValueKey(member.id),
      delay: Duration(milliseconds: 40 * (index > 8 ? 8 : index)),
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpace.m),
        decoration: _cardDecoration(),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(AppRadius.l),
            onTap: canManage ? () => _showMemberOptions(member) : null,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 14,
              ),
              child: Row(
                children: [
                  _buildAvatar(
                    url: member.userAvatar,
                    name: member.displayName,
                    highlighted: member.isAdmin,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                member.displayName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.dmSans(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: _titleText,
                                ),
                              ),
                            ),
                            if (isCurrentUser) ...[
                              const SizedBox(width: 8),
                              _pill(
                                label: l.youTag,
                                color: _isDark
                                    ? AppColors.primary
                                    : AppColors.accentDark,
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 6),
                        if (member.isAdmin)
                          Align(
                            alignment: Alignment.centerLeft,
                            child: _pill(
                              label: l.administrator,
                              color: _kSageGreen,
                              icon: Icons.shield_rounded,
                            ),
                          )
                        else
                          Text(
                            _memberSinceLabel(l, member.joinedAt),
                            style: GoogleFonts.dmSans(
                              fontSize: 13,
                              color: _mutedText,
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (canManage)
                    Icon(Icons.more_horiz_rounded, color: _mutedText),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildJoinRequestsSection(AppLocalizations l) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpace.l),
      padding: const EdgeInsets.all(AppSpace.m),
      decoration: BoxDecoration(
        color: _kSageGreen.withValues(alpha: _isDark ? 0.14 : 0.09),
        borderRadius: BorderRadius.circular(AppRadius.l),
        border: Border.all(color: _kSageGreen.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 2, 4, AppSpace.m),
            child: Row(
              children: [
                const Icon(
                  Icons.mark_email_unread_rounded,
                  size: 18,
                  color: _kSageGreen,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l.pendingJoinRequests(_joinRequests.length),
                    style: GoogleFonts.dmSans(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: _isDark ? AppColors.primary : AppColors.accentDark,
                    ),
                  ),
                ),
              ],
            ),
          ),
          for (final request in _joinRequests)
            Container(
              margin: const EdgeInsets.only(bottom: AppSpace.s),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: _cardColor,
                borderRadius: BorderRadius.circular(AppRadius.m + 4),
              ),
              child: Row(
                children: [
                  CachedProfileAvatar(
                    imageUrl: request.userAvatar,
                    userName: request.displayName,
                    radius: 22,
                    backgroundColor: _kSageGreen.withValues(alpha: 0.15),
                    textColor: _kSageGreen,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          request.displayName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.dmSans(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                            color: _titleText,
                          ),
                        ),
                        if (request.message != null &&
                            request.message!.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Text(
                              request.message!,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.dmSans(
                                fontSize: 12.5,
                                color: _mutedText,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  _RoundAction(
                    icon: Icons.close_rounded,
                    color: AppColors.error,
                    tooltip: l.reject,
                    onTap: () => _respondToJoinRequest(request, false),
                  ),
                  const SizedBox(width: 8),
                  _RoundAction(
                    icon: Icons.check_rounded,
                    color: _kSageGreen,
                    filled: true,
                    tooltip: l.accept,
                    onTap: () => _respondToJoinRequest(request, true),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(AppLocalizations l) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _kSageGreen.withValues(alpha: 0.12),
            ),
            child: const Icon(
              Icons.groups_rounded,
              size: 46,
              color: _kSageGreen,
            ),
          ),
          const SizedBox(height: AppSpace.l),
          Text(
            l.noMembers,
            style: GoogleFonts.dmSans(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: _mutedText,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final members = _sortedMembers;
    final showRequests =
        widget.isAdmin && !_isLoadingRequests && _joinRequests.isNotEmpty;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: ConstrainedContent(
          child: Column(
            children: [
              _buildHeader(l),
              Expanded(
                child: _isLoading
                    ? const Center(
                        child: CircularProgressIndicator(color: _kSageGreen),
                      )
                    : _members.isEmpty
                        ? _buildEmptyState(l)
                        : RefreshIndicator(
                            color: _kSageGreen,
                            onRefresh: () async {
                              await _loadMembers();
                              if (widget.isAdmin) await _loadJoinRequests();
                            },
                            child: ListView(
                              physics: const AlwaysScrollableScrollPhysics(),
                              padding: const EdgeInsets.fromLTRB(
                                AppSpace.l,
                                AppSpace.xs,
                                AppSpace.l,
                                AppSpace.xl,
                              ),
                              children: [
                                if (showRequests) _buildJoinRequestsSection(l),
                                for (var i = 0; i < members.length; i++)
                                  _buildMemberCard(members[i], l, i),
                              ],
                            ),
                          ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ───────────────────────── Petits widgets privés ─────────────────────────

/// Bouton rond de l'en-tête (retour / inviter).
class _HeaderButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final bool filled;

  const _HeaderButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.filled = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = filled
        ? _kSageGreen
        : (isDark ? AppColors.surfaceDark : Colors.white);
    final fg = filled
        ? Colors.white
        : (isDark ? AppColors.textPrimaryDark : const Color(0xFF1F2A28));

    return Tooltip(
      message: tooltip,
      child: Material(
        color: bg,
        shape: const CircleBorder(),
        elevation: isDark ? 0 : 1.5,
        shadowColor: Colors.black.withValues(alpha: 0.12),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(
            width: 44,
            height: 44,
            child: Icon(icon, size: 22, color: fg),
          ),
        ),
      ),
    );
  }
}

/// Bouton d'action rond (accepter / refuser une demande).
class _RoundAction extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String tooltip;
  final VoidCallback onTap;
  final bool filled;

  const _RoundAction({
    required this.icon,
    required this.color,
    required this.tooltip,
    required this.onTap,
    this.filled = false,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: filled ? color : color.withValues(alpha: 0.12),
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(
            width: 38,
            height: 38,
            child: Icon(icon, size: 20, color: filled ? Colors.white : color),
          ),
        ),
      ),
    );
  }
}

/// Apparition douce (fondu + léger glissement) d'une carte de la liste.
class _FadeSlideIn extends StatelessWidget {
  final Widget child;
  final Duration delay;

  const _FadeSlideIn({super.key, required this.child, required this.delay});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 320) + delay,
      curve: Curves.easeOutCubic,
      builder: (context, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(
          offset: Offset(0, (1 - t) * 14),
          child: child,
        ),
      ),
      child: child,
    );
  }
}
