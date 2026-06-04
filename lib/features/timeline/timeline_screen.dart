import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/activity_provider.dart';

class TimelineScreen
    extends ConsumerWidget {

  final String leadId;

  const TimelineScreen({

    super.key,

    required this.leadId,
  });

  @override
  Widget build(

    BuildContext context,

    WidgetRef ref,
  ) {

    final activities =
        ref.watch(
      activityProvider,
    );

    final filteredActivities =
        activities.where((activity) {

      return activity.leadId ==
          leadId;

    }).toList();

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          'Timeline',
        ),

        backgroundColor:
            Colors.blue,

        foregroundColor:
            Colors.white,
      ),

      body:
          filteredActivities.isEmpty

              ? const Center(

                  child: Text(
                    'No Activities Yet',
                  ),
                )

              : ListView.builder(

                  padding:
                      const EdgeInsets.all(
                    20,
                  ),

                  itemCount:
                      filteredActivities
                          .length,

                  itemBuilder:
                      (context, index) {

                    final activity =
                        filteredActivities[
                            index];

                    return Container(

                      margin:
                          const EdgeInsets.only(
                        bottom: 16,
                      ),

                      padding:
                          const EdgeInsets.all(
                        18,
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
                                Colors.black
                                    .withValues(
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

                      child: Row(

                        children: [

                          Container(

                            padding:
                                const EdgeInsets
                                    .all(12),

                            decoration:
                                BoxDecoration(

                              color:
                                  Colors.blue
                                      .shade100,

                              shape:
                                  BoxShape.circle,
                            ),

                            child: const Icon(
                              Icons.history,
                              color:
                                  Colors.blue,
                            ),
                          ),

                          const SizedBox(
                              width: 16),

                          Expanded(

                            child: Column(

                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,

                              children: [

                                Text(

                                  activity.action,

                                  style:
                                      const TextStyle(

                                    fontWeight:
                                        FontWeight
                                            .bold,

                                    fontSize: 16,
                                  ),
                                ),

                                const SizedBox(
                                    height: 8),

                                Text(
                                  activity
                                      .performedBy,
                                ),

                                const SizedBox(
                                    height: 6),

                                Text(

                                  activity
                                      .timestamp
                                      .toString(),

                                  style:
                                      const TextStyle(

                                    color:
                                        Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
    );
  }
}