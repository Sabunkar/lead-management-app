// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fl_chart/fl_chart.dart';

import '../../providers/lead_provider.dart';
import '../../providers/task_provider.dart';

class ReportsScreen
    extends ConsumerWidget {

  const ReportsScreen({
    super.key,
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

    final tasks =
        ref.watch(
      taskProvider,
    );

    /// LEAD METRICS

    final totalLeads =
        leads.length;

    final convertedLeads =
        leads.where((lead) {

      return lead.status ==
          'Converted';

    }).length;

    final interestedLeads =
        leads.where((lead) {

      return lead.status ==
          'Interested';

    }).length;

    final lostLeads =
        leads.where((lead) {

      return lead.status ==
          'Lost';

    }).length;

    final escalatedLeads =
        leads.where((lead) {

      return lead.isEscalated;

    }).length;

    /// TASK METRICS

    final completedTasks =
        tasks.where((task) {

      return task.isCompleted;

    }).length;

    final pendingTasks =
        tasks.where((task) {

      return !task.isCompleted;

    }).length;

    /// CONVERSION RATE

    final conversionRate =
        totalLeads == 0

            ? 0

            : ((convertedLeads /
                        totalLeads) *
                    100)
                .toStringAsFixed(1);

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          'Reports',
        ),

        backgroundColor:
            Colors.blue,

        foregroundColor:
            Colors.white,
      ),

      body: SingleChildScrollView(

        padding:
            const EdgeInsets.all(
          20,
        ),

        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            /// SUMMARY CARD

            Container(

              width: double.infinity,

              padding:
                  const EdgeInsets.all(
                24,
              ),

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

                  const Text(

                    'CRM Performance',

                    style: TextStyle(

                      color:
                          Colors.white,

                      fontSize: 24,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(

                    'Conversion Rate: $conversionRate%',

                    style:
                        const TextStyle(

                      color:
                          Colors.white70,

                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// LEAD ANALYTICS

            reportCard(

              title:
                  'Lead Summary',

              children: [

                reportRow(
                  'Total Leads',
                  totalLeads.toString(),
                ),

                reportRow(
                  'Converted Leads',
                  convertedLeads
                      .toString(),
                ),

                reportRow(
                  'Interested Leads',
                  interestedLeads
                      .toString(),
                ),

                reportRow(
                  'Lost Leads',
                  lostLeads.toString(),
                ),

                reportRow(
                  'Escalated Leads',
                  escalatedLeads
                      .toString(),
                ),
              ],
            ),

            const SizedBox(height: 24),

            /// TASK ANALYTICS

            reportCard(

              title:
                  'Task Summary',

              children: [

                reportRow(
                  'Completed Tasks',
                  completedTasks
                      .toString(),
                ),

                reportRow(
                  'Pending Tasks',
                  pendingTasks
                      .toString(),
                ),
              ],
            ),

            const SizedBox(height: 24),

            /// PIE CHART

            Container(

              width: double.infinity,

              padding:
                  const EdgeInsets.all(
                20,
              ),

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

                    'Lead Distribution',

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
                                lostLeads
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
          ],
        ),
      ),
    );
  }

  Widget reportCard({

    required String title,

    required List<Widget> children,
  }) {

    return Container(

      width: double.infinity,

      padding:
          const EdgeInsets.all(
        20,
      ),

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

          Text(

            title,

            style: const TextStyle(

              fontSize: 22,

              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          ...children,
        ],
      ),
    );
  }

  Widget reportRow(
    String label,
    String value,
  ) {

    return Padding(

      padding:
          const EdgeInsets.only(
        bottom: 14,
      ),

      child: Row(

        mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

        children: [

          Text(

            label,

            style: const TextStyle(
              fontSize: 16,
            ),
          ),

          Text(

            value,

            style: const TextStyle(

              fontSize: 16,

              fontWeight:
                  FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}