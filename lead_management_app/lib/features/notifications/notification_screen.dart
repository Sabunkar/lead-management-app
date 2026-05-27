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

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          'Notifications',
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

                    return Container(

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

                        title: Text(

                          notification.title,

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

                        subtitle:
                            Padding(

                          padding:
                              const EdgeInsets.only(
                            top: 8,
                          ),

                          child: Column(

                            crossAxisAlignment:
                                CrossAxisAlignment.start,

                            children: [

                              Text(
                                notification.message,
                              ),

                              const SizedBox(
                                  height: 8),

                              Text(

                                formatTime(
                                  notification.createdAt,
                                ),

                                style:
                                    TextStyle(

                                  color:
                                      Colors.grey.shade600,

                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),

                        trailing:
                            notification.isRead

                                ? null

                                : IconButton(

                                    onPressed: () {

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
                                      Icons.done,
                                    ),
                                  ),
                      ),
                    );
                  },
                ),
    );
  }
}