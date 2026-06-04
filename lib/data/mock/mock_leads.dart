import '../models/lead_model.dart';

class MockLeads {

  static final List<LeadModel>
      allLeads = [

    /// TEAM 1

    LeadModel(

      id: '1',

      name: 'John Doe',

      email:
          'john@example.com',

      phone:
          '9876543210',

      status: 'New',

      priority: 'High',

      assignedTo: '3',

      assignedToName:
          'Field Executive',

      createdBy: '2',

      regionId: 'north',

      teamId: 'team_1',

      createdAt:
          DateTime.now(),

      updatedAt:
          DateTime.now(),
    ),

    LeadModel(

      id: '2',

      name:
          'Sarah Wilson',

      email:
          'sarah@example.com',

      phone:
          '9876543211',

      status:
          'Interested',

      priority:
          'Medium',

      assignedTo: '3',

      assignedToName:
          'Field Executive',

      createdBy: '2',

      regionId: 'north',

      teamId: 'team_1',

      createdAt:
          DateTime.now(),

      updatedAt:
          DateTime.now(),
    ),

    /// TEAM 2

    LeadModel(

      id: '3',

      name:
          'Michael Brown',

      email:
          'michael@example.com',

      phone:
          '9876543212',

      status:
          'Contacted',

      priority: 'Low',

      assignedTo: '99',

      assignedToName:
          'Other Executive',

      createdBy: '99',

      regionId: 'south',

      teamId: 'team_2',

      isEscalated: true,

      createdAt:
          DateTime.now(),

      updatedAt:
          DateTime.now(),
    ),
  ];
}