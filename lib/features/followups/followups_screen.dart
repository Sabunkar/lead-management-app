import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/lead_provider.dart';

class FollowUpsScreen
    extends ConsumerWidget {

  final String userId;

  const FollowUpsScreen({

    super.key,

    required this.userId,
  });

  @override
  Widget build(

    BuildContext context,

    WidgetRef ref,
  ) {

    final leads =
        ref.watch(
      leadProvider,
    );

    final followUps =
        leads.where((lead) {

      return lead.assignedTo ==
              userId &&
          lead.followUpDate !=
              null;

    }).toList();

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          'Follow-ups',
        ),

        centerTitle: true,

        backgroundColor:
            Colors.blue,

        foregroundColor:
            Colors.white,
      ),

      body:
          followUps.isEmpty

              ? Center(

                  child: Column(

                    mainAxisAlignment:
                        MainAxisAlignment.center,

                    children: [

                      Icon(

                        Icons.event_available,

                        size: 80,

                        color:
                            Colors.grey.shade400,
                      ),

                      const SizedBox(
                          height: 16),

                      Text(

                        'No Follow-ups Scheduled',

                        style:
                            TextStyle(

                          fontSize: 20,

                          fontWeight:
                              FontWeight.bold,

                          color:
                              Colors.grey.shade600,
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
                      followUps.length,

                  itemBuilder:
                      (context, index) {

                    final lead =
                        followUps[index];

                    final now =
                        DateTime.now();

                    final isToday =

                        lead.followUpDate!
                                    .day ==
                                now.day &&
                            lead.followUpDate!
                                    .month ==
                                now.month &&
                            lead.followUpDate!
                                    .year ==
                                now.year;

                    final isOverdue =

                        lead.followUpDate!
                            .isBefore(now);

                    Color statusColor =
                        Colors.orange;

                    String statusText =
                        'Upcoming';

                    if (isToday) {

                      statusColor =
                          Colors.green;

                      statusText =
                          'Today';
                    }

                    if (isOverdue &&
                        !isToday) {

                      statusColor =
                          Colors.red;

                      statusText =
                          'Overdue';
                    }

                    return Container(

                      margin:
                          const EdgeInsets.only(
                        bottom: 16,
                      ),

                      decoration:
                          BoxDecoration(

                        color:
                            Colors.white,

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
                              statusColor,

                          child: const Icon(

                            Icons.calendar_today,

                            color:
                                Colors.white,
                          ),
                        ),

                        title: Text(

                          lead.name,

                          style:
                              const TextStyle(

                            fontWeight:
                                FontWeight.bold,

                            fontSize: 16,
                          ),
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
                                lead.email,
                              ),

                              const SizedBox(
                                  height: 8),

                              Text(

                                'Follow-up: //',
                              ),

                              const SizedBox(
                                  height: 10),

                              Container(

                                padding:
                                    const EdgeInsets.symmetric(

                                  horizontal:
                                      12,

                                  vertical: 6,
                                ),

                                decoration:
                                    BoxDecoration(

                                  color:
                                      statusColor,

                                  borderRadius:
                                      BorderRadius.circular(
                                    20,
                                  ),
                                ),

                                child: Text(

                                  statusText,

                                  style:
                                      const TextStyle(

                                    color:
                                        Colors.white,

                                    fontWeight:
                                        FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
