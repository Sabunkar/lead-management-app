import 'package:flutter/material.dart';

import '../../data/models/user_model.dart';

import '../dashboard/dashboard_screen.dart';
import '../leads/lead_list_screen.dart';
import '../reports/reports_screen.dart';
import '../settings/settings_screen.dart';

class MainNavigationScreen
    extends StatefulWidget {

  final UserModel user;

  const MainNavigationScreen({

    super.key,

    required this.user,
  });

  @override
  State<MainNavigationScreen>
      createState() =>
          _MainNavigationScreenState();
}

class _MainNavigationScreenState
    extends State<MainNavigationScreen> {

  int currentIndex = 0;

  late final List<Widget> screens;

  @override
  void initState() {

    super.initState();

    screens = [

      /// DASHBOARD

      DashboardScreen(
        user: widget.user,
      ),

      /// LEADS

      LeadListScreen(
        user: widget.user,
      ),

      /// REPORTS

      widget.user.role ==
              'field_executive'

          ? const Center(

              child: Text(

                'Reports Restricted',

                style: TextStyle(
                  fontSize: 24,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            )

          : const ReportsScreen(),

      /// SETTINGS

      SettingsScreen(
        user: widget.user,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: screens[currentIndex],

      bottomNavigationBar:
          BottomNavigationBar(

        currentIndex:
            currentIndex,

        onTap: (index) {

          /// RESTRICT REPORTS
          /// FOR FIELD EXECUTIVE

          if (index == 2 &&
              widget.user.role ==
                  'field_executive') {

            ScaffoldMessenger.of(
              context,
            ).showSnackBar(

              const SnackBar(

                content: Text(
                  'Access Restricted',
                ),
              ),
            );

            return;
          }

          setState(() {

            currentIndex = index;
          });
        },

        type:
            BottomNavigationBarType
                .fixed,

        selectedItemColor:
            Colors.blue,

        unselectedItemColor:
            Colors.grey,

        items: const [

          BottomNavigationBarItem(

            icon: Icon(
              Icons.dashboard,
            ),

            label: 'Dashboard',
          ),

          BottomNavigationBarItem(

            icon: Icon(
              Icons.people,
            ),

            label: 'Leads',
          ),

          BottomNavigationBarItem(

            icon: Icon(
              Icons.bar_chart,
            ),

            label: 'Reports',
          ),

          BottomNavigationBarItem(

            icon: Icon(
              Icons.settings,
            ),

            label: 'Settings',
          ),
        ],
      ),
    );
  }
}