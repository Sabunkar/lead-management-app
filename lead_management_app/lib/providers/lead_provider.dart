import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/mock/mock_leads.dart';

import '../data/models/lead_model.dart';

final leadProvider =
    NotifierProvider<
        LeadNotifier,
        List<LeadModel>>(
  LeadNotifier.new,
);

class LeadNotifier
    extends Notifier<
        List<LeadModel>> {

  @override
  List<LeadModel> build() {

    return MockLeads.allLeads;
  }

  /// ADD LEAD

  void addLead(
    LeadModel lead,
  ) {

    state = [
      ...state,
      lead,
    ];
  }

  /// DELETE LEAD

  void deleteLead(
    String leadId,
  ) {

    state = state.where((lead) {

      return lead.id !=
          leadId;

    }).toList();
  }

  /// UPDATE STATUS

  void updateLeadStatus({

    required String leadId,

    required String status,
  }) {

    state = [

      for (final lead in state)

        if (lead.id == leadId)

          lead.copyWith(

            status: status,

            updatedAt:
                DateTime.now(),
          )

        else

          lead,
    ];
  }

  /// UPDATE NOTES

  void updateLeadNotes({

    required String leadId,

    required String notes,
  }) {

    state = [

      for (final lead in state)

        if (lead.id == leadId)

          lead.copyWith(

            notes: notes,

            updatedAt:
                DateTime.now(),
          )

        else

          lead,
    ];
  }

  /// UPDATE FOLLOW-UP DATE

  void updateFollowUpDate({

    required String leadId,

    required DateTime followUpDate,
  }) {

    state = [

      for (final lead in state)

        if (lead.id == leadId)

          lead.copyWith(

            followUpDate:
                followUpDate,

            updatedAt:
                DateTime.now(),
          )

        else

          lead,
    ];
  }

  /// ESCALATE LEAD

  void escalateLead(
    String leadId,
  ) {

    state = [

      for (final lead in state)

        if (lead.id == leadId)

          lead.copyWith(

            isEscalated: true,

            updatedAt:
                DateTime.now(),
          )

        else

          lead,
    ];
  }

  /// TOTAL LEADS

  int totalLeads() {

    return state.length;
  }

  /// CONVERTED LEADS

  int convertedLeads() {

    return state.where((lead) {

      return lead.status ==
          'Converted';

    }).length;
  }

  /// INTERESTED LEADS

  int interestedLeads() {

    return state.where((lead) {

      return lead.status ==
          'Interested';

    }).length;
  }

  /// ESCALATED LEADS

  int escalatedLeads() {

    return state.where((lead) {

      return lead.isEscalated;

    }).length;
  }

  /// GET LEAD BY ID

  LeadModel getLeadById(
    String leadId,
  ) {

    return state.firstWhere(

      (lead) {

        return lead.id ==
            leadId;
      },
    );
  }
}