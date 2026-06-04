// ignore_for_file: unused_import

import '../mock/mock_leads.dart';
import '../mock/mock_activities.dart';

import '../models/lead_model.dart';
import '../models/user_model.dart';
import '../models/activity_model.dart';

class LeadRepository {

  /// ROLE-BASED LEAD ACCESS

  List<LeadModel> getLeadsForUser(
    UserModel user,
  ) {

    /// ADMIN

    if (user.role == 'admin') {

      return MockLeads.allLeads;
    }

    /// TEAM LEAD

    if (user.role ==
        'team_lead') {

      return MockLeads.allLeads
          .where((lead) {

        return lead.teamId ==
            user.teamId;

      }).toList();
    }

    /// FIELD EXECUTIVE

    return MockLeads.allLeads
        .where((lead) {

      return lead.assignedTo ==
          user.id;

    }).toList();
  }

  /// UPDATE LEAD STATUS

  void updateLeadStatus({

    required String leadId,

    required String status,
  }) {

    final lead =
        MockLeads.allLeads
            .firstWhere(

      (lead) {

        return lead.id ==
            leadId;
      },
    );

    /// FIND INDEX

    final index =
        MockLeads.allLeads
            .indexWhere(

      (item) {

        return item.id ==
            leadId;
      },
    );

    /// UPDATE IMMUTABLY

    if (index != -1) {

      MockLeads.allLeads[index] =
          lead.copyWith(

        status: status,

        updatedAt:
            DateTime.now(),
      );
    }

    /// ADD ACTIVITY

    addActivity(

      leadId: leadId,

      action:
          'Status changed to $status',

      performedBy:
          'Current User',
    );
  }

  /// ADD ACTIVITY

  void addActivity({

    required String leadId,

    required String action,

    required String performedBy,
  }) {

    MockActivities.activities.insert(

      0,

      ActivityModel(

        id: DateTime.now()
            .millisecondsSinceEpoch
            .toString(),

        leadId: leadId,

        action: action,

        performedBy:
            performedBy,

        timestamp:
            DateTime.now(),
      ),
    );
  }
}