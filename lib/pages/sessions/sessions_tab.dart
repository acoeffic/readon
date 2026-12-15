import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../../models/reading_session.dart';
import '../../widgets/constrained_content.dart';
import '../../models/reading_flow.dart';
import '../../models/book.dart';
import '../../services/reading_session_service.dart';
import '../../services/flow_service.dart';
import '../../widgets/cached_book_cover.dart';
import '../feed/widgets/flow_card.dart';
import '../feed/flow_detail_page.dart';
import 'session_detail_page.dart';
import 'widgets/sessions_calendar.dart';

/// Onglet « Mes sessions » : carte de flow, calendrier du mois (couverture +
/// heatmap par jour) et sessions du jour sélectionné (05/12/2026 — remplace
/// l'ancienne liste paginée groupée par date).
class SessionsTab extends StatefulWidget {
  const SessionsTab({super.key});

  @override
  State<SessionsTab> createState() => _SessionsTabState();
}

class _SessionsTabState extends State<SessionsTab> {
  final ReadingSessionService _sessionService = ReadingSessionService();
  final FlowService _flowService = FlowService();

  ReadingFlow? _flow;
  bool _isLoading = true;
  bool _monthLoading = false;

  late DateTime _month; // 1er du mois affiché
  late DateTime _selectedDay;

  /// Cache des sessions par mois (clé « yyyy-mm »), vidé au rafraîchissement.
  final Map<String, List<Map<String, dynamic>>> _monthCache = {};

  static String _key(DateTime m) =>
      '${m.year}-${m.month.toString().padLeft(2, '0')}';

  List<Map<String, dynamic>> get _monthSessions =>
      _monthCache[_key(_month)] ?? const [];

  @override
  void initState() {
    super.initState();
    final today = SessionsCalendar.dayOf(DateTime.now());
    _selectedDay = today;
    _month = DateTime(today.year, today.month);
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    _monthCache.clear();
    final results = await Future.wait([
      _flowService.getUserFlow(),
      _fetchMonth(_month),
    ]);
    if (!mounted) return;
    setState(() {
      _flow = results[0] as ReadingFlow;
      _isLoading = false;
    });
  }

  Future<List<Map<String, dynamic>>> _fetchMonth(DateTime month) async {
    final data = await _sessionService.getSessionsInRange(
      month,
      DateTime(month.year, month.month + 1),
    );
    _monthCache[_key(month)] = data;
    return data;
  }

  Future<void> _goToMonth(DateTime month) async {
    final today = DateTime.now();
    final isCurrent = month.year == today.year && month.month == today.month;
    setState(() {
      _month = month;
      // Mois courant : on revient sur aujourd'hui ; sinon sur le 1er du mois.
      _selectedDay = isCurrent
          ? SessionsCalendar.dayOf(today)
          : DateTime(month.year, month.month);
    });
    if (!_monthCache.containsKey(_key(month))) {
      setState(() => _monthLoading = true);
      await _fetchMonth(month);
      if (!mounted) return;
      setState(() => _monthLoading = false);
    }
  }

  List<Map<String, dynamic>> _sessionsOfSelectedDay() {
    return _monthSessions.where((data) {
      final start = DateTime.parse(data['start_time'] as String).toLocal();
      return SessionsCalendar.dayOf(start) == _selectedDay;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final now = DateTime.now();
    final isCurrentMonth = _month.year == now.year && _month.month == now.month;
    final daySessions = _sessionsOfSelectedDay();
    final l10n = AppLocalizations.of(context);

    return RefreshIndicator(
      onRefresh: _loadData,
      child: ConstrainedContent(
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          children: [
            if (_flow != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: FlowCard(
                  flow: _flow!,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => FlowDetailPage(initialFlow: _flow!),
                      ),
                    );
                  },
                ),
              ),
            SessionsCalendar(
              month: _month,
              sessions: _monthSessions,
              selectedDay: _selectedDay,
              onDaySelected: (d) => setState(() => _selectedDay = d),
              onPreviousMonth: () =>
                  _goToMonth(DateTime(_month.year, _month.month - 1)),
              onNextMonth: isCurrentMonth
                  ? null
                  : () => _goToMonth(DateTime(_month.year, _month.month + 1)),
            ),
            if (_monthLoading)
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: LinearProgressIndicator(minHeight: 2),
              ),
            const SizedBox(height: 16),
            if (daySessions.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Center(
                  child: Text(
                    l10n.noReadingSession,
                    style: const TextStyle(color: Colors.grey),
                  ),
                ),
              )
            else
              ...daySessions.map(_buildSessionCard),
          ],
        ),
      ),
    );
  }

  Widget _buildSessionCard(Map<String, dynamic> data) {
    final session = ReadingSession.fromJson(data);
    final bookData = data['books'] as Map<String, dynamic>?;
    final book = bookData != null ? Book.fromJson(bookData) : null;

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () async {
          final deleted = await Navigator.of(context).push<bool>(
            MaterialPageRoute(
              builder: (_) => SessionDetailPage(
                session: session,
                book: book,
              ),
            ),
          );
          if (deleted == true) {
            _loadData();
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              CachedBookCover(
                imageUrl: book?.coverUrl,
                isbn: book?.isbn,
                googleId: book?.googleId,
                title: book?.title,
                author: book?.author,
                width: 48,
                height: 68,
                borderRadius: BorderRadius.circular(6),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book?.title ?? AppLocalizations.of(context).unknownBook,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    if (session.isActive)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.orange.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'En cours',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.orange.shade800,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      )
                    else
                      Row(
                        children: [
                          Icon(Icons.menu_book,
                              size: 14, color: Colors.grey.shade600),
                          const SizedBox(width: 4),
                          Text(
                            '${session.pagesRead} pages',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey.shade600,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Icon(Icons.schedule,
                              size: 14, color: Colors.grey.shade600),
                          const SizedBox(width: 4),
                          Text(
                            _formatDuration(session.durationMinutes),
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    const SizedBox(height: 4),
                    Text(
                      '${AppLocalizations.of(context).pageAbbrev(session.startPage)}${session.endPage != null ? ' → ${AppLocalizations.of(context).pageAbbrev(session.endPage!)}' : ''}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                // Amazon ne fournit pas l'heure de lecture : l'heure stockée
                // est celle de la synchro, on ne l'affiche pas comme réelle.
                session.isFromKindle
                    ? 'Kindle'
                    : _formatTime(session.startTime),
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDuration(int minutes) {
    if (minutes < 60) return '${minutes}min';
    final hours = minutes ~/ 60;
    final mins = minutes % 60;
    if (mins == 0) return '${hours}h';
    return '${hours}h${mins}min';
  }

  String _formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }
}
