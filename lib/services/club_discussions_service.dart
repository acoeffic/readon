// lib/services/club_discussions_service.dart
//
// Discussions des clubs de lecture : une par livre et par club.
// Backend : table group_messages, accessible seulement par RPC (migration
// 20261228230000_club_discussions). Les messages passent par la même
// modération automatique que les commentaires (pending → approved).

import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/book.dart';
import '../models/reading_group.dart';
import 'analytics_service.dart';
import 'books_service.dart';
import 'groups_service.dart';

/// Un livre dont le club parle (ou sa lecture du moment, même sans message).
class ClubDiscussion {
  final int bookId;
  final String title;
  final String? author;
  final String? coverUrl;
  final bool isCurrent;
  final int messageCount;
  final DateTime? lastMessageAt;

  const ClubDiscussion({
    required this.bookId,
    required this.title,
    this.author,
    this.coverUrl,
    this.isCurrent = false,
    this.messageCount = 0,
    this.lastMessageAt,
  });

  factory ClubDiscussion.fromJson(Map<String, dynamic> json) => ClubDiscussion(
        bookId: (json['book_id'] as num).toInt(),
        title: json['title'] as String? ?? '',
        author: json['author'] as String?,
        coverUrl: json['cover_url'] as String?,
        isCurrent: json['is_current'] as bool? ?? false,
        messageCount: (json['message_count'] as num?)?.toInt() ?? 0,
        lastMessageAt:
            DateTime.tryParse(json['last_message_at'] as String? ?? ''),
      );
}

class ClubMessage {
  final String id;
  final String authorId;
  final String? authorName;
  final String? authorAvatar;
  final String? parentId;
  final String content;

  /// Page concernée quand l'auteur a signalé un spoiler.
  final int? page;
  final String status;

  /// Calculé par le serveur : je n'ai pas encore atteint [page].
  final bool isSpoiler;
  final DateTime createdAt;

  const ClubMessage({
    required this.id,
    required this.authorId,
    this.authorName,
    this.authorAvatar,
    this.parentId,
    required this.content,
    this.page,
    this.status = 'approved',
    this.isSpoiler = false,
    required this.createdAt,
  });

  factory ClubMessage.fromJson(Map<String, dynamic> json) => ClubMessage(
        id: json['id'] as String,
        authorId: json['author_id'] as String,
        authorName: json['author_name'] as String?,
        authorAvatar: json['author_avatar'] as String?,
        parentId: json['parent_id'] as String?,
        content: json['content'] as String? ?? '',
        page: (json['page'] as num?)?.toInt(),
        status: json['status'] as String? ?? 'pending',
        isSpoiler: json['is_spoiler'] as bool? ?? false,
        createdAt: DateTime.parse(json['created_at'] as String),
      );

  bool get isPending => status == 'pending';
  bool get isRejected => status == 'rejected';
  bool get isApproved => status == 'approved';
}

class ClubDiscussionsService {
  static const pageSize = 50;

  SupabaseClient get _supabase => Supabase.instance.client;

  String? get currentUserId => _supabase.auth.currentUser?.id;

  Future<ReadingGroup> getGroup(String groupId) =>
      GroupsService().getGroup(groupId);

  Future<Book> getBook(int bookId) => BooksService().getBookById(bookId);

  Future<List<ClubDiscussion>> getDiscussions(String groupId) async {
    final rows = await _supabase
        .rpc('get_group_discussions', params: {'p_group_id': groupId});
    return (rows as List)
        .map((r) => ClubDiscussion.fromJson(Map<String, dynamic>.from(r as Map)))
        .toList();
  }

  /// Choisit la lecture du moment (admins). `null` la retire.
  Future<void> setCurrentBook(String groupId, int? bookId) async {
    await _supabase.rpc('set_group_current_book', params: {
      'p_group_id': groupId,
      'p_book_id': bookId,
    });
    if (bookId != null) {
      unawaited(AnalyticsService().track(AnalyticsEvent.clubCurrentBookSet));
    }
  }

  /// Du plus récent au plus ancien.
  Future<List<ClubMessage>> getMessages(
    String groupId,
    int bookId, {
    DateTime? before,
  }) async {
    final rows = await _supabase.rpc('get_group_messages', params: {
      'p_group_id': groupId,
      'p_book_id': bookId,
      'p_limit': pageSize,
      if (before != null) 'p_before': before.toUtc().toIso8601String(),
    });
    return (rows as List)
        .map((r) => ClubMessage.fromJson(Map<String, dynamic>.from(r as Map)))
        .toList();
  }

  Future<int?> getMyPage(int bookId) async {
    final page = await _supabase
        .rpc('get_my_book_page', params: {'p_book_id': bookId});
    return (page as num?)?.toInt();
  }

  Future<void> postMessage({
    required String groupId,
    required int bookId,
    required String content,
    int? page,
    String? parentId,
  }) async {
    await _supabase.rpc('post_group_message', params: {
      'p_group_id': groupId,
      'p_book_id': bookId,
      'p_content': content,
      'p_page': page,
      'p_parent_id': parentId,
    });
    unawaited(AnalyticsService().track(
      AnalyticsEvent.clubMessageSent,
      properties: {'is_reply': parentId != null, 'has_spoiler': page != null},
    ));
  }

  Future<void> deleteMessage(String messageId) => _supabase
      .rpc('delete_group_message', params: {'p_message_id': messageId});
}
