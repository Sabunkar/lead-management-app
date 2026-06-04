import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/task_provider.dart';

class MyTasksScreen
    extends ConsumerWidget {

  final String userId;

  const MyTasksScreen({

    super.key,

    required this.userId,
  });

  @override
  Widget build(

    BuildContext context,

    WidgetRef ref,
  ) {

    final tasks =
        ref.watch(
      taskProvider,
    );

    /// FILTER USER TASKS

    final myTasks =
        tasks.where((task) {

      return task.assignedToId ==
          userId;

    }).toList();

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          'My Tasks',
        ),

        centerTitle: true,

        backgroundColor:
            Colors.blue,

        foregroundColor:
            Colors.white,
      ),

      body:
          myTasks.isEmpty

              ? Center(

                  child: Column(

                    mainAxisAlignment:
                        MainAxisAlignment.center,

                    children: [

                      Icon(

                        Icons.task_alt,

                        size: 80,

                        color:
                            Colors.grey.shade400,
                      ),

                      const SizedBox(
                          height: 16),

                      Text(

                        'No Tasks Assigned',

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
                      myTasks.length,

                  itemBuilder:
                      (context, index) {

                    final task =
                        myTasks[index];

                    final isOverdue =

                        !task.isCompleted &&
                            task.dueDate
                                .isBefore(
                              DateTime.now(),
                            );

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
                              task.isCompleted

                                  ? Colors.green

                                  : isOverdue

                                      ? Colors.red

                                      : Colors.orange,

                          child: Icon(

                            task.isCompleted

                                ? Icons.check

                                : Icons.pending,

                            color:
                                Colors.white,
                          ),
                        ),

                        title: Text(

                          task.title,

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

                                'Assigned By: ${task.assignedTo}',
                              ),

                              const SizedBox(
                                  height: 6),

                              Text(

                                'Due: ${task.dueDate.day}/${task.dueDate.month}/${task.dueDate.year}',
                              ),

                              const SizedBox(
                                  height: 10),

                              if (task.isCompleted)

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
                                        Colors.green,

                                    borderRadius:
                                        BorderRadius.circular(
                                      20,
                                    ),
                                  ),

                                  child:
                                      const Text(

                                    'Completed',

                                    style:
                                        TextStyle(

                                      color:
                                          Colors.white,

                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),
                                )

                              else if (isOverdue)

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
                                        Colors.red,

                                    borderRadius:
                                        BorderRadius.circular(
                                      20,
                                    ),
                                  ),

                                  child:
                                      const Text(

                                    'Overdue',

                                    style:
                                        TextStyle(

                                      color:
                                          Colors.white,

                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),
                                )

                              else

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
                                        Colors.orange,

                                    borderRadius:
                                        BorderRadius.circular(
                                      20,
                                    ),
                                  ),

                                  child:
                                      const Text(

                                    'Pending',

                                    style:
                                        TextStyle(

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

                        trailing:
                            !task.isCompleted

                                ? IconButton(

                                    onPressed:
                                        () {

                                      ref
                                          .read(
                                            taskProvider.notifier,
                                          )
                                          .completeTask(
                                            task.id,
                                          );

                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(

                                        const SnackBar(

                                          behavior:
                                              SnackBarBehavior.floating,

                                          content:
                                              Text(
                                            'Task Completed',
                                          ),
                                        ),
                                      );
                                    },

                                    icon:
                                        const Icon(
                                      Icons.check_circle,

                                      color:
                                          Colors.green,
                                    ),
                                  )

                                : null,
                      ),
                    );
                  },
                ),
    );
  }
}