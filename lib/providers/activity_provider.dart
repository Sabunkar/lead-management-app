import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/mock/mock_activities.dart';
import '../data/models/activity_model.dart';

final activityProvider =
    NotifierProvider<ActivityNotifier, List<ActivityModel>>(
  ActivityNotifier.new,
);

class ActivityNotifier extends Notifier<List<ActivityModel>> {
  @override
  List<ActivityModel> build() => MockActivities.activities;

  void addActivity({
    required String leadId,
    required String action,
    required String performedBy,
  }) {
    final activity = ActivityModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      leadId: leadId,
      action: action,
      performedBy: performedBy,
      timestamp: DateTime.now(),
    );

    state = [activity, ...state];
  }
}