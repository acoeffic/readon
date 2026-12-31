// lib/services/notifications_service.dart
// Service pour gérer les notifications (likes et commentaires)

import 'dart:io' show Platform;
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:lexday/utils/device_l10n.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

enum NotificationType {
  like,
  comment,
  commentReply,
  friendRequest,
  groupJoinRequest,
  groupMessage,
  groupReply,
  groupInvitation;

  static NotificationType fromString(String type) {
    switch (type) {
      case 'like':
        return NotificationType.like;
      case 'comment':
        return NotificationType.comment;
      case 'comment_reply':
        return NotificationType.commentReply;
      case 'friend_request':
        return NotificationType.friendRequest;
      case 'group_join_request':
        return NotificationType.groupJoinRequest;
      case 'group_message':
        return NotificationType.groupMessage;
      case 'group_reply':
        return NotificationType.groupReply;
      case 'group_invitation':
        return NotificationType.groupInvitation;
      default:
        return NotificationType.like;
    }
  }
}

class AppNotification {
  final String id;
  final NotificationType type;
  final int activityId;
  final String fromUserId;
  final String fromUserName;
  final String? fromUserAvatar;
  final Map<String, dynamic>? activityPayload;
  final String? commentContent;
  final bool isRead;
  final DateTime createdAt;

  AppNotification({
    required this.id,
    required this.type,
    required this.activityId,
    required this.fromUserId,
    required this.fromUserName,
    this.fromUserAvatar,
    this.activityPayload,
    this.commentContent,
    required this.isRead,
    required this.createdAt,
  });

  factory AppNotification.fromJson(dynamic json) {
    final map = json is Map<String, dynamic> 
        ? json 
        : Map<String, dynamic>.from(json as Map);
    
    return AppNotification(
      id: map['id']?.toString() ?? '',
      type: NotificationType.fromString(map['type']?.toString() ?? 'like'),
      activityId: (map['activity_id'] as num?)?.toInt() ?? 0,
      fromUserId: map['from_user_id']?.toString() ?? '',
      fromUserName: map['from_user_name']?.toString() ?? 'Un utilisateur',
      fromUserAvatar: map['from_user_avatar']?.toString(),
      activityPayload: map['activity_payload'] as Map<String, dynamic>?,
      commentContent: map['comment_content']?.toString(),
      isRead: map['is_read'] == true,
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'].toString())
          : DateTime.now(),
    );
  }

  String get _clubName => activityPayload?['group_name']?.toString() ?? '';

  String get message {
    final bookTitle = activityPayload?['book_title']?.toString() ?? deviceL10n().notifYourReading;

    switch (type) {
      case NotificationType.like:
        return deviceL10n().notifLiked(fromUserName, bookTitle);
      case NotificationType.comment:
        return deviceL10n().notifCommented(fromUserName, bookTitle);
      case NotificationType.commentReply:
        return deviceL10n().notifReplied(fromUserName, bookTitle);
      case NotificationType.friendRequest:
        return deviceL10n().notifFriendRequest(fromUserName);
      case NotificationType.groupJoinRequest:
        final groupName = activityPayload?['group_name']?.toString() ?? deviceL10n().notifYourClub;
        return deviceL10n().notifGroupJoin(fromUserName, groupName);
      case NotificationType.groupMessage:
        return deviceL10n().clubTalkedAbout(_clubName, fromUserName, bookTitle);
      case NotificationType.groupReply:
        return deviceL10n().clubRepliedToYou(fromUserName, bookTitle);
      case NotificationType.groupInvitation:
        return deviceL10n().clubInvitedYou(_clubName, fromUserName);
    }
  }

  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(createdAt);

    final l10n = deviceL10n();
    String cap(String s) =>
        s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
    if (difference.inMinutes < 1) {
      return l10n.justNow;
    } else if (difference.inHours < 1) {
      return cap(l10n.timeAgoMinutes(difference.inMinutes));
    } else if (difference.inDays < 1) {
      return cap(l10n.timeAgoHours(difference.inHours));
    } else if (difference.inDays < 7) {
      return cap(l10n.timeAgoDays(difference.inDays));
    }

    String m;
    try {
      m = DateFormat.MMM(Platform.localeName.split(RegExp('[_-]')).first)
          .format(createdAt);
    } catch (_) {
      m = DateFormat.MMM('en').format(createdAt);
    }
    if (createdAt.year == now.year) {
      return '${createdAt.day} $m';
    }
    return '${createdAt.day} $m ${createdAt.year}';
  }
}

class NotificationsService {
  final SupabaseClient _supabase = Supabase.instance.client;

  /// Récupérer les notifications de l'utilisateur
  Future<List<AppNotification>> getNotifications({
    int limit = 20,
    int offset = 0,
  }) async {
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return [];

      final response = await _fetchNotifications(userId, limit, offset);

      if (response == null || (response as List).isEmpty) return [];

      return (response as List)
          .map((item) => AppNotification.fromJson(item))
          .toList();
    } catch (e) {
      debugPrint('Erreur getNotifications: $e');
      return [];
    }
  }

  /// v2 ajoute les notifications de club. Tant que la migration
  /// club_discussions n'est pas en place, on retombe sur l'ancienne RPC.
  Future<dynamic> _fetchNotifications(
      String userId, int limit, int offset) async {
    try {
      return await _supabase.rpc(
        'get_user_notifications_v2',
        params: {'p_limit': limit, 'p_offset': offset},
      );
    } on PostgrestException catch (e) {
      if (e.code != 'PGRST202') rethrow; // PGRST202 : fonction inconnue
      return _supabase.rpc(
        'get_user_notifications',
        params: {'p_user_id': userId, 'p_limit': limit, 'p_offset': offset},
      );
    }
  }

  /// Compter les notifications non lues
  Future<int> getUnreadCount() async {
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return 0;

      final response = await _supabase.rpc(
        'count_unread_notifications',
        params: {'p_user_id': userId},
      );

      return (response as num?)?.toInt() ?? 0;
    } catch (e) {
      debugPrint('Erreur getUnreadCount: $e');
      return 0;
    }
  }

  /// Marquer les notifications comme lues
  Future<void> markAsRead({List<String>? notificationIds}) async {
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return;

      if (notificationIds != null && notificationIds.isNotEmpty) {
        await _supabase
            .from('notifications')
            .update({'is_read': true})
            .eq('user_id', userId)
            .inFilter('id', notificationIds);
      } else {
        await _supabase
            .from('notifications')
            .update({'is_read': true})
            .eq('user_id', userId)
            .eq('is_read', false);
      }
    } catch (e) {
      debugPrint('Erreur markAsRead: $e');
    }
  }

  /// Marquer toutes les notifications comme lues
  Future<void> markAllAsRead() async {
    await markAsRead();
  }

  /// Supprimer une notification.
  Future<void> deleteNotification(String notificationId) async {
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return;
      await _supabase
          .from('notifications')
          .delete()
          .eq('id', notificationId)
          .eq('user_id', userId);
    } catch (e) {
      debugPrint('Erreur deleteNotification: $e');
      rethrow;
    }
  }

  /// Stream en temps réel des notifications
  Stream<List<AppNotification>> watchNotifications() {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return Stream.value([]);

    return _supabase
        .from('notifications')
        .stream(primaryKey: ['id'])
        .eq('user_id', userId)
        .order('created_at', ascending: false)
        .asyncMap((_) async => await getNotifications());
  }

  /// Stream du compteur de notifications non lues
  Stream<int> watchUnreadCount() {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return Stream.value(0);

    return _supabase
        .from('notifications')
        .stream(primaryKey: ['id'])
        .eq('user_id', userId)
        .order('created_at')
        .map((data) {
          return data.where((notif) => notif['is_read'] == false).length;
        });
  }
}
