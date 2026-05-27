import '../models/user_model.dart';

class MockUsers {

  static const users = [

    UserModel(

      id: '1',

      name: 'Admin User',

      email:
          'admin@gmail.com',

      role: 'admin',

      regionId: 'all',

      teamId: 'all',
    ),

    UserModel(

      id: '2',

      name: 'Team Lead',

      email:
          'lead@gmail.com',

      role: 'team_lead',

      regionId: 'north',

      teamId: 'team_1',
    ),

    UserModel(

      id: '3',

      name:
          'Field Executive',

      email:
          'field@gmail.com',

      role:
          'field_executive',

      regionId: 'north',

      teamId: 'team_1',
    ),
  ];
}