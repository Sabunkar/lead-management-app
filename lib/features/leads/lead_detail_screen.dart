// ignore_for_file: use_build_context_synchronously, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/lead_model.dart';
import '../../providers/activity_provider.dart';
import '../../providers/lead_provider.dart';
import '../../providers/task_provider.dart';

import '../timeline/timeline_screen.dart';

class LeadDetailScreen extends ConsumerStatefulWidget {
  final LeadModel lead;

  const LeadDetailScreen({
    super.key,
    required this.lead,
  });

  @override
  ConsumerState<LeadDetailScreen> createState() =>
      _LeadDetailScreenState();
}

class _LeadDetailScreenState
    extends ConsumerState<LeadDetailScreen> {
  late String selectedStatus;

  late String pendingStatus;

  late TextEditingController notesController;

  final TextEditingController taskController =
      TextEditingController();

  DateTime? selectedFollowUpDate;

  DateTime? selectedTaskDate;

  @override
  void initState() {
    super.initState();

    selectedStatus = widget.lead.status;

    pendingStatus = widget.lead.status;

    notesController = TextEditingController(
      text: widget.lead.notes,
    );

    selectedFollowUpDate =
        widget.lead.followUpDate;
  }

  @override
  void dispose() {
    notesController.dispose();
    taskController.dispose();
    super.dispose();
  }

  Color getStatusColor(String status) {
    switch (status) {
      case 'New':
        return Colors.blue;

      case 'Interested':
        return Colors.orange;

      case 'Converted':
        return Colors.green;

      case 'Contacted':
        return Colors.purple;

      case 'Lost':
        return Colors.red;

      default:
        return Colors.grey;
    }
  }

  /// UPDATE STATUS

  void updateStatus(String value) {
    setState(() {
      selectedStatus = value;
      pendingStatus = value;
    });

    ref
        .read(leadProvider.notifier)
        .updateLeadStatus(
          leadId: widget.lead.id,
          status: value,
        );

    ref
        .read(activityProvider.notifier)
        .addActivity(
          leadId: widget.lead.id,
          action:
              'Status changed to $value',
          performedBy:
              'Current User',
        );

    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        behavior:
            SnackBarBehavior.floating,
        content: Text(
          'Lead marked as $value',
        ),
      ),
    );
  }

  /// SAVE NOTES

  void saveNotes() {
    ref
        .read(leadProvider.notifier)
        .updateLeadNotes(
          leadId: widget.lead.id,
          notes: notesController.text,
        );

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        behavior:
            SnackBarBehavior.floating,
        content: Text('Notes Saved'),
      ),
    );
  }

  /// FOLLOW-UP DATE

  Future<void>
      selectFollowUpDate() async {
    final pickedDate =
        await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );

    if (pickedDate != null) {
      setState(() {
        selectedFollowUpDate =
            pickedDate;
      });

      ref
          .read(leadProvider.notifier)
          .updateFollowUpDate(
            leadId: widget.lead.id,
            followUpDate: pickedDate,
          );

      ref
          .read(activityProvider.notifier)
          .addActivity(
            leadId: widget.lead.id,
            action:
                'Follow-up scheduled',
            performedBy:
                'Current User',
          );

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          behavior:
              SnackBarBehavior
                  .floating,
          content: Text(
            'Follow-up Scheduled',
          ),
        ),
      );
    }
  }

  /// TASK DATE

  Future<void> selectTaskDate() async {
    final pickedDate =
        await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );

    if (pickedDate != null) {
      setState(() {
        selectedTaskDate =
            pickedDate;
      });
    }
  }

  /// CREATE TASK

  void createTask() {
    if (taskController.text.isEmpty ||
        selectedTaskDate == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          behavior:
              SnackBarBehavior
                  .floating,
          content: Text(
            'Add task + due date',
          ),
        ),
      );

      return;
    }

    final leads =
        ref.read(leadProvider);

    final currentLead =
        leads.firstWhere(
      (lead) =>
          lead.id == widget.lead.id,
    );

    ref
        .read(taskProvider.notifier)
        .addTask(
          leadId: currentLead.id,
          title: taskController.text,
          assignedToId:
              currentLead.assignedTo,
          assignedTo:
              currentLead
                  .assignedToName,
          dueDate: selectedTaskDate!,
        );

    ref
        .read(activityProvider.notifier)
        .addActivity(
          leadId: currentLead.id,
          action: 'Task Assigned',
          performedBy:
              'Current User',
        );

    taskController.clear();

    setState(() {
      selectedTaskDate = null;
    });

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        behavior:
            SnackBarBehavior.floating,
        content: Text(
          'Task Created Successfully',
        ),
      ),
    );
  }

  /// DELETE LEAD

  void showDeleteDialog(
    BuildContext context,
    LeadModel currentLead,
  ) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title:
              const Text('Delete Lead'),
          content: const Text(
            'Are you sure you want to delete this lead?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child:
                  const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                ref
                    .read(
                      leadProvider
                          .notifier,
                    )
                    .deleteLead(
                      currentLead.id,
                    );

                Navigator.pop(context);
                Navigator.pop(context);
              },
              style:
                  ElevatedButton.styleFrom(
                backgroundColor:
                    Colors.red,
                foregroundColor:
                    Colors.white,
              ),
              child:
                  const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  Widget detailCard({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Container(
      width: double.infinity,
      padding:
          const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(20),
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
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor:
                Colors.blue.shade50,
            child: Icon(
              icon,
              color: Colors.blue,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color:
                        Colors.grey.shade600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style:
                      const TextStyle(
                    fontWeight:
                        FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget aiSuggestionTile({
    required IconData icon,
    required String text,
  }) {
    return Padding(
      padding:
          const EdgeInsets.only(
        bottom: 16,
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color:
                Colors.deepPurple,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style:
                  const TextStyle(
                fontSize: 15,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final leads =
        ref.watch(leadProvider);

    final currentLead =
        leads.firstWhere(
      (lead) =>
          lead.id == widget.lead.id,
    );

    final tasks =
        ref.watch(taskProvider);

    final leadTasks =
        tasks.where((task) {
      return task.leadId ==
          currentLead.id;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title:
            const Text('Lead Details'),
        backgroundColor:
            getStatusColor(
          currentLead.status,
        ),
        foregroundColor:
            Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              showDeleteDialog(
                context,
                currentLead,
              );
            },
            icon:
                const Icon(Icons.delete),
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
            Text(
              currentLead.name,
              style:
                  const TextStyle(
                fontSize: 32,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Container(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: getStatusColor(
                  currentLead.status,
                ),
                borderRadius:
                    BorderRadius.circular(
                  20,
                ),
              ),
              child: Text(
                currentLead.status,
                style:
                    const TextStyle(
                  color: Colors.white,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 30),

            DropdownButtonFormField(
              initialValue:
                  pendingStatus,
              decoration:
                  const InputDecoration(
                labelText:
                    'Update Status',
                border:
                    OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'New',
                  child: Text('New'),
                ),
                DropdownMenuItem(
                  value: 'Contacted',
                  child:
                      Text('Contacted'),
                ),
                DropdownMenuItem(
                  value: 'Interested',
                  child:
                      Text('Interested'),
                ),
                DropdownMenuItem(
                  value: 'Converted',
                  child:
                      Text('Converted'),
                ),
                DropdownMenuItem(
                  value: 'Lost',
                  child: Text('Lost'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    pendingStatus =
                        value;
                  });
                }
              },
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  updateStatus(
                    pendingStatus,
                  );
                },
                style:
                    ElevatedButton.styleFrom(
                  backgroundColor:
                      Colors.green,
                  foregroundColor:
                      Colors.white,
                ),
                child: const Text(
                  'Save Status',
                  style: TextStyle(
                    fontSize: 18,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            TextField(
              controller:
                  notesController,
              maxLines: 4,
              decoration:
                  InputDecoration(
                hintText:
                    'Add notes...',
                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                    16,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: saveNotes,
                style:
                    ElevatedButton.styleFrom(
                  backgroundColor:
                      Colors.blue,
                  foregroundColor:
                      Colors.white,
                ),
                child:
                    const Text('Save Notes'),
              ),
            ),

            const SizedBox(height: 30),

            /// TASK SECTION

            Container(
              width: double.infinity,
              padding:
                  const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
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
                    blurRadius: 10,
                    offset:
                        const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Tasks',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 16),

                  TextField(
                    controller:
                        taskController,
                    decoration:
                        const InputDecoration(
                      hintText:
                          'Enter task title',
                      border:
                          OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 16),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child:
                        ElevatedButton.icon(
                      onPressed:
                          selectTaskDate,
                      style:
                          ElevatedButton.styleFrom(
                        backgroundColor:
                            Colors.deepPurple,
                        foregroundColor:
                            Colors.white,
                      ),
                      icon: const Icon(
                        Icons.calendar_month,
                      ),
                      label: Text(
                        selectedTaskDate ==
                                null
                            ? 'Select Due Date'
                            : selectedTaskDate!
                                .toString()
                                .split(' ')[0],
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed:
                          createTask,
                      style:
                          ElevatedButton.styleFrom(
                        backgroundColor:
                            Colors.orange,
                        foregroundColor:
                            Colors.white,
                      ),
                      child:
                          const Text(
                        'Create Task',
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  if (leadTasks.isNotEmpty)
                    Column(
                      children:
                          leadTasks.map(
                        (task) {
                          return Container(
                            margin:
                                const EdgeInsets.only(
                              bottom: 12,
                            ),
                            padding:
                                const EdgeInsets.all(
                              16,
                            ),
                            decoration:
                                BoxDecoration(
                              color: Colors
                                  .grey
                                  .shade100,
                              borderRadius:
                                  BorderRadius.circular(
                                16,
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment
                                            .start,
                                    children: [
                                      Text(
                                        task.title,
                                        style:
                                            TextStyle(
                                          fontWeight:
                                              FontWeight.bold,
                                          fontSize:
                                              16,
                                          decoration:
                                              task.isCompleted
                                                  ? TextDecoration.lineThrough
                                                  : null,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 6,
                                      ),
                                      Text(
                                        'Due: ${task.dueDate.toString().split(' ')[0]}',
                                      ),
                                      const SizedBox(
                                        height: 4,
                                      ),
                                      Text(
                                        'Assigned: ${task.assignedTo}',
                                      ),
                                    ],
                                  ),
                                ),
                                Checkbox(
                                  value:
                                      task.isCompleted,
                                  onChanged:
                                      (value) {
                                    ref
                                        .read(
                                          taskProvider.notifier,
                                        )
                                        .completeTask(
                                          task.id,
                                        );
                                  },
                                ),
                              ],
                            ),
                          );
                        },
                      ).toList(),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// FOLLOW-UP

            Container(
              width: double.infinity,
              padding:
                  const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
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
                    blurRadius: 10,
                    offset:
                        const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Follow Up',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 16),

                  Text(
                    selectedFollowUpDate ==
                            null
                        ? 'No Follow-up Scheduled'
                        : selectedFollowUpDate!
                            .toString()
                            .split(' ')[0],
                    style: TextStyle(
                      fontSize: 16,
                      color:
                          selectedFollowUpDate ==
                                  null
                              ? Colors.grey
                              : Colors.purple,
                      fontWeight:
                          selectedFollowUpDate ==
                                  null
                              ? FontWeight.normal
                              : FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child:
                        ElevatedButton.icon(
                      onPressed:
                          selectFollowUpDate,
                      style:
                          ElevatedButton.styleFrom(
                        backgroundColor:
                            Colors.purple,
                        foregroundColor:
                            Colors.white,
                      ),
                      icon: const Icon(
                        Icons.calendar_today,
                      ),
                      label: const Text(
                        'Schedule Follow-up',
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// TIMELINE BUTTON

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          TimelineScreen(
                        leadId:
                            currentLead.id,
                      ),
                    ),
                  );
                },
                style:
                    ElevatedButton.styleFrom(
                  backgroundColor:
                      Colors.blue,
                  foregroundColor:
                      Colors.white,
                ),
                icon:
                    const Icon(Icons.history),
                label: const Text(
                  'View Timeline',
                  style: TextStyle(
                    fontSize: 18,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            detailCard(
              title: 'Email',
              value: currentLead.email,
              icon: Icons.email,
            ),

            const SizedBox(height: 16),

            detailCard(
              title: 'Phone',
              value: currentLead.phone,
              icon: Icons.phone,
            ),

            const SizedBox(height: 16),

            detailCard(
              title: 'Priority',
              value: currentLead.priority,
              icon: Icons.priority_high,
            ),

            const SizedBox(height: 16),

            detailCard(
              title: 'Assigned To',
              value:
                  currentLead.assignedToName,
              icon: Icons.person,
            ),

            const SizedBox(height: 16),

            detailCard(
              title: 'Notes',
              value:
                  currentLead.notes.isEmpty
                      ? 'No Notes'
                      : currentLead.notes,
              icon: Icons.notes,
            ),

            const SizedBox(height: 30),

            /// AI SUGGESTIONS

            Container(
              width: double.infinity,
              padding:
                  const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color:
                    Colors.deepPurple
                        .shade50,
                borderRadius:
                    BorderRadius.circular(
                  24,
                ),
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(
                        Icons.auto_awesome,
                        color:
                            Colors.deepPurple,
                      ),
                      SizedBox(width: 10),
                      Text(
                        'AI Suggestions',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight:
                              FontWeight.bold,
                          color:
                              Colors.deepPurple,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  aiSuggestionTile(
                    icon: Icons.phone,
                    text:
                        currentLead.status ==
                                'New'
                            ? 'Call this lead within 24 hours to improve conversion.'
                            : currentLead.status ==
                                    'Interested'
                                ? 'Schedule a follow-up meeting soon.'
                                : currentLead.status ==
                                        'Converted'
                                    ? 'Upsell premium services to this client.'
                                    : 'Re-engage with a personalized offer.',
                  ),

                  aiSuggestionTile(
                    icon:
                        Icons.trending_up,
                    text:
                        currentLead.priority ==
                                'High'
                            ? 'High priority lead detected. Immediate attention recommended.'
                            : 'Normal priority workflow is sufficient.',
                  ),

                  aiSuggestionTile(
                    icon: Icons.warning,
                    text:
                        currentLead
                                .isEscalated
                            ? 'Escalated lead requires management review.'
                            : 'No escalation currently required.',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}