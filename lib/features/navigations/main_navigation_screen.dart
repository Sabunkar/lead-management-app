import 'package:flutter/material.dart';

import '../../data/models/user_model.dart';

import '../dashboard/dashboard_screen.dart';
import '../leads/lead_list_screen.dart';
import '../reports/reports_screen.dart';
import '../settings/settings_screen.dart';

import '../tasks/my_tasks_screen.dart';
import 'package:lead_management_app/features/followups/followups_screen.dart';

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

  late final List<
      BottomNavigationBarItem> navItems;

  @override
  void initState() {

    super.initState();

    /// FIELD EXECUTIVE NAVIGATION

    if (widget.user.role ==
        'field_executive') {

      screens = [

        /// DASHBOARD

        DashboardScreen(
          user: widget.user,
        ),

        /// MY TASKS

        MyTasksScreen(
          userId: widget.user.id,
        ),

        /// FOLLOW-UPS

        FollowUpsScreen(
          userId: widget.user.id,
        ),

        /// SETTINGS

        SettingsScreen(
          user: widget.user,
        ),
      ];

      navItems = const [

        BottomNavigationBarItem(

          icon: Icon(
            Icons.dashboard,
          ),

          label: 'Dashboard',
        ),

        BottomNavigationBarItem(

          icon: Icon(
            Icons.task,
          ),

          label: 'Tasks',
        ),

        BottomNavigationBarItem(

          icon: Icon(
            Icons.follow_the_signs,
          ),

          label: 'Follow-ups',
        ),

        BottomNavigationBarItem(

          icon: Icon(
            Icons.settings,
          ),

          label: 'Settings',
        ),
      ];

    } else {

      /// ADMIN + TEAM LEAD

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

        const ReportsScreen(),

        /// SETTINGS

        SettingsScreen(
          user: widget.user,
        ),
      ];

      navItems = const [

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
      ];
    }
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

          setState(() {

            currentIndex =
                index;
          });
        },

        type:
            BottomNavigationBarType
                .fixed,

        selectedItemColor:
            Colors.blue,

        unselectedItemColor:
            Colors.grey,

        items: navItems,
      ),
    );
  }
}