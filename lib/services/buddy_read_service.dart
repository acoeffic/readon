// lib/services/buddy_read_service.dart
//
// « Lire ensemble » : lecture partagée d'un même livre entre deux amis.
// Backend : table buddy_reads + RPC invite_buddy_read / respond_buddy_read /
// end_buddy_read / get_my_buddy_reads (migration 20261116000000_buddy_reads).

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'analytics_service.dart';
import 'books_service.dart';

class BuddyRead {
  final String id;

  /// 'pending' ou 'active'
  final String status;
  final bool isInviter;

  final int bookId;
  final String title;
  final String? author;
  final String? coverUrl;
  final int? pageCount;

  final String partnerId;
  final String partnerName;
  final String? partnerAvatar;

  final int? myPage;
  final int? partnerPage;
  final int? myMinutes7d;

  /// null si le partenaire masque ses heures de lecture.
  final int? partnerMinutes7d;

  const BuddyRead({
    required this.id,
    required this.status,
    required this.isInviter,
    required this.bookId,
    required this.title,
    this.author,
    this.coverUrl,
    this.pageCount,
    required this.partnerId,
    required this.partnerName,
    this.partnerAvatar,
    this.myPage,
    this.partnerPage,
    this.myMinutes7d,
    this.partnerMinutes7d,
  });

  bool get isActive => status == 'active';
  bool get isPendingForMe => status == 'pending' && !isInviter;
  bool get isPendingForPartner => status == 'pending' && isInviter;

  factory BuddyRead.fromJson(Map<String, dynamic> json) {
    final book = Map<String, dynamic>.from(json['book'] as Map);
    final partner = Map<String, dynamic>.from(json['partner'] as Map);
    int? asInt(dynamic v) => (v as num?)?.toInt();
    return BuddyRead(
      id: json['id'] as String,
      status: json['status'] as String? ?? 'pending',
      isInviter: json['is_inviter'] as bool? ?? false,
      bookId: (book['id'] as num).toInt(),
      title: book['title'] as String? ?? '',
      author: book['author'] as String?,
      coverUrl: book['cover_url'] as String?,
      pageCount: asInt(book['page_count']),
      partnerId: partner['id'] as String,
      partnerName: (partner['display_name'] as String?)?.trim().isNotEmpty ==
              true
          ? partner['display_name'] as String
          : '?',
      partnerAvatar: partner['avatar_url'] as String?,
      myPage: asInt(json['my_page']),
      partnerPage: asInt(json['partner_page']),
      myMinutes7d: asInt(json['my_minutes_7d']),
      partnerMinutes7d: asInt(json['partner_minutes_7d']),
    );
  }
}

class BuddyReadService {
  final SupabaseClient _supabase = Supabase.instance.client;

  /// Mes « lire ensemble » ouverts (invitations et lectures actives).
  /// Best-effort : toute erreur (ex. migration pas encore appliquée) → [].
  Future<List<BuddyRead>> fetchMine() async {
    try {
      if (_supabase.auth.currentUser == null) return [];
      final res = await _supabase.rpc('get_my_buddy_reads');
      if (res == null) return [];
      return (res as List)
          .map((e) => BuddyRead.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    } catch (e) {
      debugPrint('Erreur BuddyReadService.fetchMine: $e');
      return [];
    }
  }

  /// Passe le livre en « en cours » pour moi, sans rétrograder un livre déjà
  /// commencé ou terminé.
  Future<void> _ensureReading(int bookId) async {
    try {
      final booksService = BooksService();
      final status = await booksService.getBookStatus(bookId);
      if (status == null || status == 'to_read') {
        await booksService.updateBookStatus(bookId, 'reading');
      }
    } catch (e) {
      debugPrint('Erreur BuddyReadService._ensureReading: $e');
    }
  }

  /// Invite [friendId] à lire [bookId] ensemble. true si l'invitation existe
  /// (envoyée maintenant ou déjà ouverte).
  Future<bool> invite({required String friendId, required int bookId}) async {
    try {
      await _supabase.rpc(
        'invite_buddy_read',
        params: {'p_friend_id': friendId, 'p_book_id': bookId},
      );
      await _ensureReading(bookId);
      unawaited(AnalyticsService().track(
        AnalyticsEvent.buddyReadInvited,
        properties: {'book_id': bookId},
      ));
      return true;
    } catch (e) {
      debugPrint('Erreur BuddyReadService.invite: $e');
      return false;
    }
  }

  /// Répond à une invitation. À l'acceptation, le livre passe en « en cours »
  /// dans ma bibliothèque pour que ma progression soit visible.
  Future<bool> respond(BuddyRead read, {required bool accept}) async {
    try {
      await _supabase.rpc(
        'respond_buddy_read',
        params: {'p_id': read.id, 'p_accept': accept},
      );
      if (accept) await _ensureReading(read.bookId);
      unawaited(AnalyticsService().track(
        accept
            ? AnalyticsEvent.buddyReadAccepted
            : AnalyticsEvent.buddyReadDeclined,
        properties: {'book_id': read.bookId},
      ));
      return true;
    } catch (e) {
      debugPrint('Erreur BuddyReadService.respond: $e');
      return false;
    }
  }

  /// Annule une invitation ou arrête une lecture commune.
  Future<bool> end(BuddyRead read) async {
    try {
      await _supabase.rpc('end_buddy_read', params: {'p_id': read.id});
      unawaited(AnalyticsService().track(
        AnalyticsEvent.buddyReadEnded,
        properties: {'book_id': read.bookId, 'was_active': read.isActive},
      ));
      return true;
    } catch (e) {
      debugPrint('Erreur BuddyReadService.end: $e');
      return false;
    }
  }
}
