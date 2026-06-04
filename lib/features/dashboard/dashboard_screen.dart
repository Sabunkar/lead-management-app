// ignore_for_file: duplicate_ignore, deprecated_member_use

import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fl_chart/fl_chart.dart';

import '../../data/models/user_model.dart';

import '../../providers/lead_provider.dart';
import '../../providers/task_provider.dart';

import '../notifications/notification_screen.dart';

class DashboardScreen
    extends ConsumerWidget {

  final UserModel user;

  const DashboardScreen({

    super.key,

    required this.user,
  });

  @override
  Widget build(

    BuildContext context,

    WidgetRef ref,
  ) {

    final leads =
        ref.watch(leadProvider);

    final tasks =
        ref.watch(taskProvider);

    /// LEAD METRICS

    final totalLeads =
        leads.length;

    final convertedLeads =
        leads.where((lead) {

      return lead.status ==
          'Converted';

    }).length;

    final escalatedLeads =
        leads.where((lead) {

      return lead.isEscalated;

    }).length;

    final interestedLeads =
        leads.where((lead) {

      return lead.status ==
          'Interested';

    }).length;

    final newLeads =
        leads.where((lead) {

      return lead.status == 'New';

    }).length;

    final lostLeadCount =
        leads.where((lead) {

      return lead.status == 'Lost';

    }).length;

    final followUpsToday =
        leads.where((lead) {

      if (lead.followUpDate ==
          null) {

        return false;
      }

      final today =
          DateTime.now();

      return lead.followUpDate!
                  .day ==
              today.day &&
          lead.followUpDate!
                  .month ==
              today.month &&
          lead.followUpDate!
                  .year ==
              today.year;

    }).length;

    /// TASK METRICS

    final totalTasks =
        tasks.length;

    final completedTasks =
        tasks.where((task) {

      return task.isCompleted;

    }).length;

    final pendingTasks =
        tasks.where((task) {

      return !task.isCompleted;

    }).length;

    final overdueTasks =
        tasks.where((task) {

      return !task.isCompleted &&
          task.dueDate.isBefore(
            DateTime.now(),
          );

    }).length;

    /// EXECUTIVE PERFORMANCE

    final executivePerformance =
        <String, int>{};

    for (final lead in leads) {

      if (lead.status ==
          'Converted') {

        executivePerformance[
                lead.assignedToName] =

            (executivePerformance[
                        lead.assignedToName] ??
                    0) +
                1;
      }
    }

    /// NOTIFICATION BADGE

    final notificationCount =
        escalatedLeads +
            followUpsToday +
            pendingTasks;

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          'Dashboard',
        ),

        backgroundColor:
            Colors.blue,

        foregroundColor:
            Colors.white,

        actions: [

          IconButton(

            onPressed: () {

              Navigator.push(

                context,

                MaterialPageRoute(

                  builder: (_) {

                    return const NotificationScreen();
                  },
                ),
              );
            },

            icon: Stack(

              clipBehavior:
                  Clip.none,

              children: [

                const Icon(
                  Icons.notifications,
                ),

                if (notificationCount >
                    0)

                  Positioned(

                    right: -4,

                    top: -4,

                    child: Container(

                      padding:
                          const EdgeInsets.all(
                        4,
                      ),

                      decoration:
                          const BoxDecoration(

                        color:
                            Colors.red,

                        shape:
                            BoxShape.circle,
                      ),

                      child: Text(

                        '$notificationCount',

                        style:
                            const TextStyle(

                          color:
                              Colors.white,

                          fontSize: 10,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(

        padding:
            const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            /// USER INFO

            Container(

              width: double.infinity,

              padding:
                  const EdgeInsets.all(20),

              decoration: BoxDecoration(

                color: Colors.blue,

                borderRadius:
                    BorderRadius.circular(
                  24,
                ),
              ),

              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                children: [

                  Text(

                    'Welcome ${user.name}',

                    style:
                        const TextStyle(

                      color:
                          Colors.white,

                      fontSize: 24,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(

                    user.role
                        .toUpperCase(),

                    style:
                        const TextStyle(

                      color:
                          Colors.white70,

                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// LEADS

            const Text(

              'Leads',

              style: TextStyle(

                fontSize: 18,

                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            GridView.count(

              crossAxisCount: 2,

              shrinkWrap: true,

              physics:
                  const NeverScrollableScrollPhysics(),

              mainAxisSpacing: 16,

              crossAxisSpacing: 16,

              childAspectRatio: 0.9,

              children: [

                dashboardCard(

                  title:
                      'Total Leads',

                  value:
                      totalLeads
                          .toString(),

                  icon: Icons.people,

                  color: Colors.blue,
                ),

                dashboardCard(

                  title: 'Converted',

                  value:
                      convertedLeads
                          .toString(),

                  icon:
                      Icons.check_circle,

                  color: Colors.green,
                ),

                dashboardCard(

                  title: 'Interested',

                  value:
                      interestedLeads
                          .toString(),

                  icon:
                      Icons.trending_up,

                  color: Colors.orange,
                ),

                dashboardCard(

                  title: 'Escalated',

                  value:
                      escalatedLeads
                          .toString(),

                  icon: Icons.warning,

                  color: Colors.red,
                ),
              ],
            ),

            const SizedBox(height: 24),

            /// TASKS

            const Text(

              'Tasks',

              style: TextStyle(

                fontSize: 18,

                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            GridView.count(

              crossAxisCount: 2,

              shrinkWrap: true,

              physics:
                  const NeverScrollableScrollPhysics(),

              mainAxisSpacing: 16,

              crossAxisSpacing: 16,

              childAspectRatio: 0.9,

              children: [

                dashboardCard(

                  title: 'Total Tasks',

                  value:
                      totalTasks
                          .toString(),

                  icon: Icons.task,

                  color:
                      Colors.deepPurple,
                ),

                dashboardCard(

                  title:
                      'Pending Tasks',

                  value:
                      pendingTasks
                          .toString(),

                  icon:
                      Icons.pending_actions,

                  color: Colors.orange,
                ),

                dashboardCard(

                  title:
                      'Completed Tasks',

                  value:
                      completedTasks
                          .toString(),

                  icon:
                      Icons.check_circle,

                  color: Colors.green,
                ),

                dashboardCard(

                  title:
                      'Overdue Tasks',

                  value:
                      overdueTasks
                          .toString(),

                  icon: Icons.warning,

                  color: Colors.red,
                ),
              ],
            ),

            /// LEAD ANALYTICS

            const SizedBox(height: 30),

            Container(

              width: double.infinity,

              padding:
                  const EdgeInsets.all(20),

              decoration: BoxDecoration(

                color: Colors.white,

                borderRadius:
                    BorderRadius.circular(
                  24,
                ),

                boxShadow: [

                  BoxShadow(

                    color:
                        Colors.black.withValues(
                      alpha: 0.05,
                    ),

                    blurRadius: 10,

                    offset:
                        const Offset(
                      0,
                      4,
                    ),
                  ),
                ],
              ),

              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  const Text(

                    'Lead Analytics',

                    style: TextStyle(

                      fontSize: 22,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 30),

                  SizedBox(

                    height: 250,

                    child: PieChart(

                      PieChartData(

                        sections: [

                          PieChartSectionData(

                            value:
                                newLeads
                                    .toDouble(),

                            color:
                                Colors.blue,

                            title:
                                'New',

                            radius: 60,
                          ),

                          PieChartSectionData(

                            value:
                                interestedLeads
                                    .toDouble(),

                            color:
                                Colors.orange,

                            title:
                                'Interested',

                            radius: 60,
                          ),

                          PieChartSectionData(

                            value:
                                convertedLeads
                                    .toDouble(),

                            color:
                                Colors.green,

                            title:
                                'Converted',

                            radius: 60,
                          ),

                          PieChartSectionData(

                            value:
                                lostLeadCount
                                    .toDouble(),

                            color:
                                Colors.red,

                            title:
                                'Lost',

                            radius: 60,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            /// FOLLOW-UP ALERT

            if (followUpsToday > 0) ...[

              const SizedBox(height: 24),

              Container(

                width: double.infinity,

                padding:
                    const EdgeInsets.all(16),

                decoration: BoxDecoration(

                  color:
                      Colors.orange.shade50,

                  borderRadius:
                      BorderRadius.circular(
                    16,
                  ),
                ),

                child: Row(

                  children: [

                    const Icon(

                      Icons.event,

                      color: Colors.orange,
                    ),

                    const SizedBox(width: 12),

                    Expanded(

                      child: Text(

                        '$followUpsToday follow-up due today',

                        style:
                            const TextStyle(

                          color:
                              Colors.orange,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            /// EXECUTIVE PERFORMANCE

            if (executivePerformance
                .isNotEmpty) ...[

              const SizedBox(height: 24),

              const Text(

                'Executive Performance',

                style: TextStyle(

                  fontSize: 18,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              ...executivePerformance
                  .entries
                  .map((entry) {

                return Container(

                  margin:
                      const EdgeInsets.only(
                    bottom: 16,
                  ),

                  padding:
                      const EdgeInsets.all(
                    16,
                  ),

                  decoration: BoxDecoration(

                    color:
                        Colors.white,

                    borderRadius:
                        BorderRadius.circular(
                      18,
                    ),
                  ),

                  child: Row(

                    children: [

                      CircleAvatar(

                        backgroundColor:
                            Colors.blue,

                        child: Text(

                          entry.key[0],

                          style:
                              const TextStyle(

                            color:
                                Colors.white,
                          ),
                        ),
                      ),

                      const SizedBox(width: 16),

                      Expanded(

                        child: Text(

                          entry.key,

                          style:
                              const TextStyle(

                            fontWeight:
                                FontWeight.bold,

                            fontSize: 16,
                          ),
                        ),
                      ),

                      Container(

                        padding:
                            const EdgeInsets.symmetric(

                          horizontal: 14,

                          vertical: 8,
                        ),

                        decoration:
                            BoxDecoration(

                          color:
                              Colors.green,

                          borderRadius:
                              BorderRadius.circular(
                            20,
                          ),
                        ),

                        child: Text(

                          '${entry.value} Converted',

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
                );
              }),
            ],
          ],
        ),
      ),
    );
  }

  Widget dashboardCard({

    required String title,

    required String value,

    required IconData icon,

    required Color color,
  }) {

    return Container(

      padding:
          const EdgeInsets.all(16),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
            BorderRadius.circular(24),

        boxShadow: [

          BoxShadow(

            color:
                Colors.black.withValues(
              alpha: 0.05,
            ),

            blurRadius: 10,

            offset:
                const Offset(0, 4),
          ),
        ],
      ),

      child: Column(

        mainAxisAlignment:
            MainAxisAlignment.center,

        children: [

          Icon(

            icon,

            color: color,

            size: 34,
          ),

          const SizedBox(height: 10),

          Flexible(

            child: Text(

              value,

              overflow:
                  TextOverflow.ellipsis,

              style: TextStyle(

                fontSize: 24,

                fontWeight:
                    FontWeight.bold,

                color: color,
              ),
            ),
          ),

          const SizedBox(height: 6),

          Flexible(

            child: Text(

              title,

              textAlign:
                  TextAlign.center,

              overflow:
                  TextOverflow.ellipsis,

              maxLines: 2,

              style:
                  const TextStyle(

                fontSize: 14,

                fontWeight:
                    FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}