import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/models/notification_model.dart';

final notificationProvider =
    NotifierProvider<NotificationNotifier, List<NotificationModel>>(
  NotificationNotifier.new,
);

class NotificationNotifier extends Notifier<List<NotificationModel>> {
  @override
  List<NotificationModel> build() => [];

  /// ADD NOTIFICATION
  void addNotification({
    required String title,
    required String message,
  }) {
    final notification = NotificationModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      message: message,
      createdAt: DateTime.now(),
    );

    state = [notification, ...state];
  }

  /// MARK READ
  void markAsRead(String id) {
    state = [
      for (final notification in state)
        if (notification.id == id)
          notification.copyWith(isRead: true)
        else
          notification,
    ];
  }

  /// MARK ALL READ
  void markAllAsRead() {
    state = [
      for (final notification in state)
        notification.copyWith(isRead: true),
    ];
  }

  /// UNREAD COUNT
  int unreadCount() {
    return state.where((n) => !n.isRead).length;
  }
}