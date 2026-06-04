import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/notification_provider.dart';

class NotificationScreen
    extends ConsumerWidget {

  const NotificationScreen({
    super.key,
  });

  String formatTime(
    DateTime time,
  ) {

    final now =
        DateTime.now();

    final difference =
        now.difference(time);

    if (difference.inMinutes <
        1) {

      return 'Just now';
    }

    if (difference.inHours <
        1) {

      return '${difference.inMinutes} min ago';
    }

    if (difference.inDays <
        1) {

      return '${difference.inHours} hr ago';
    }

    return '${difference.inDays} day ago';
  }

  @override
  Widget build(

    BuildContext context,

    WidgetRef ref,
  ) {

    final notifications =
        ref.watch(
      notificationProvider,
    );

    final unreadCount =
        notifications.where((n) {

      return !n.isRead;

    }).length;

    return Scaffold(

      appBar: AppBar(

        title: Text(
          'Notifications ($unreadCount)',
        ),

        centerTitle: true,

        backgroundColor:
            Colors.blue,

        foregroundColor:
            Colors.white,
      ),

      body:
          notifications.isEmpty

              ? Center(

                  child: Column(

                    mainAxisAlignment:
                        MainAxisAlignment
                            .center,

                    children: [

                      Icon(

                        Icons.notifications_none,

                        size: 80,

                        color:
                            Colors.grey
                                .shade400,
                      ),

                      const SizedBox(
                          height: 20),

                      Text(

                        'No Notifications Yet',

                        style:
                            TextStyle(

                          fontSize: 20,

                          color:
                              Colors.grey
                                  .shade600,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(
                          height: 8),

                      Text(

                        'CRM activities will appear here',

                        style:
                            TextStyle(

                          color:
                              Colors.grey
                                  .shade500,
                        ),
                      ),
                    ],
                  ),
                )

              : ListView.builder(

                  padding:
                      const EdgeInsets.all(
                    16,
                  ),

                  itemCount:
                      notifications.length,

                  itemBuilder:
                      (context, index) {

                    final notification =
                        notifications[index];

                    return AnimatedContainer(

                      duration:
                          const Duration(
                        milliseconds:
                            300,
                      ),

                      margin:
                          const EdgeInsets.only(
                        bottom: 16,
                      ),

                      decoration:
                          BoxDecoration(

                        color:
                            notification.isRead

                                ? Colors.white

                                : Colors.blue.shade50,

                        borderRadius:
                            BorderRadius.circular(
                          20,
                        ),

                        border: Border.all(

                          color:
                              notification.isRead

                                  ? Colors.grey.shade200

                                  : Colors.blue.shade100,
                        ),

                        boxShadow: [

                          BoxShadow(

                            color:
                                Colors.black.withValues(
                              alpha: 0.05,
                            ),

                            blurRadius:
                                10,

                            offset:
                                const Offset(
                              0,
                              4,
                            ),
                          ),
                        ],
                      ),

                      child: ListTile(

                        contentPadding:
                            const EdgeInsets.all(
                          20,
                        ),

                        leading:
                            CircleAvatar(

                          radius: 24,

                          backgroundColor:
                              notification.isRead

                                  ? Colors.grey.shade300

                                  : Colors.blue,

                          child: Icon(

                            notification.isRead

                                ? Icons.notifications

                                : Icons.notifications_active,

                            color:
                                notification.isRead

                                    ? Colors.grey.shade700

                                    : Colors.white,
                          ),
                        ),

                        title: Row(

                          children: [

                            Expanded(

                              child: Text(

                                notification.title,

                                overflow:
                                    TextOverflow.ellipsis,

                                style:
                                    TextStyle(

                                  fontWeight:
                                      FontWeight.bold,

                                  fontSize: 16,

                                  color:
                                      notification.isRead

                                          ? Colors.black87

                                          : Colors.blue,
                                ),
                              ),
                            ),

                            if (!notification
                                .isRead)

                              Container(

                                width: 10,

                                height: 10,

                                decoration:
                                    const BoxDecoration(

                                  color:
                                      Colors.blue,

                                  shape:
                                      BoxShape.circle,
                                ),
                              ),
                          ],
                        ),

                        subtitle:
                            Padding(

                          padding:
                              const EdgeInsets.only(
                            top: 10,
                          ),

                          child: Column(

                            crossAxisAlignment:
                                CrossAxisAlignment.start,

                            children: [

                              Text(

                                notification.message,

                                style:
                                    const TextStyle(

                                  fontSize: 14,
                                ),
                              ),

                              const SizedBox(
                                  height: 10),

                              Row(

                                children: [

                                  Icon(

                                    Icons.access_time,

                                    size: 14,

                                    color:
                                        Colors.grey
                                            .shade600,
                                  ),

                                  const SizedBox(
                                      width:
                                          4),

                                  Text(

                                    formatTime(
                                      notification.createdAt,
                                    ),

                                    style:
                                        TextStyle(

                                      color:
                                          Colors.grey
                                              .shade600,

                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        trailing:
                            notification.isRead

                                ? null

                                : IconButton(

                                    onPressed:
                                        () {

                                      ref
                                          .read(
                                            notificationProvider.notifier,
                                          )
                                          .markAsRead(
                                            notification.id,
                                          );
                                    },

                                    icon:
                                        const Icon(
                                      Icons.done_all,
                                      color:
                                          Colors.green,
                                    ),
                                  ),

                        onTap: () {

                          if (!notification
                              .isRead) {

                            ref
                                .read(
                                  notificationProvider.notifier,
                                )
                                .markAsRead(
                                  notification.id,
                                );
                          }
                        },
                      ),
                    );
                  },
                ),
    );
  }
}