// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import '../../data/models/user_model.dart';

class SettingsScreen
    extends StatefulWidget {

  final UserModel user;

  const SettingsScreen({

    super.key,

    required this.user,
  });

  @override
  State<SettingsScreen>
      createState() =>
          _SettingsScreenState();
}

class _SettingsScreenState
    extends State<SettingsScreen> {

  bool darkMode = false;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          'Settings',
        ),

        backgroundColor:
            Colors.blue,

        foregroundColor:
            Colors.white,
      ),

      body: SingleChildScrollView(

        padding:
            const EdgeInsets.all(20),

        child: Column(

          children: [

            /// PROFILE CARD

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

                children: [

                  CircleAvatar(

                    radius: 40,

                    backgroundColor:
                        Colors.white,

                    child: Text(

                      widget.user.name[0]
                          .toUpperCase(),

                      style:
                          const TextStyle(

                        fontSize: 32,

                        fontWeight:
                            FontWeight.bold,

                        color:
                            Colors.blue,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  Text(

                    widget.user.name,

                    style:
                        const TextStyle(

                      color:
                          Colors.white,

                      fontSize: 24,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(

                    widget.user.email,

                    style:
                        const TextStyle(

                      color:
                          Colors.white70,

                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Container(

                    padding:
                        const EdgeInsets.symmetric(

                      horizontal: 16,

                      vertical: 8,
                    ),

                    decoration:
                        BoxDecoration(

                      color:
                          Colors.white,

                      borderRadius:
                          BorderRadius.circular(
                        20,
                      ),
                    ),

                    child: Text(

                      widget.user.role
                          .toUpperCase(),

                      style:
                          const TextStyle(

                        color:
                            Colors.blue,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// SETTINGS OPTIONS

            settingsTile(

              icon: Icons.person,

              title: 'Profile',

              subtitle:
                  'Manage account info',
            ),

            settingsTile(

              icon: Icons.security,

              title: 'Privacy & Security',

              subtitle:
                  'App permissions & access',
            ),

            settingsTile(

              icon: Icons.notifications,

              title: 'Notifications',

              subtitle:
                  'Manage CRM alerts',
            ),

            /// DARK MODE

            Container(

              margin:
                  const EdgeInsets.only(
                bottom: 16,
              ),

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
                        const Offset(
                      0,
                      4,
                    ),
                  ),
                ],
              ),

              child: SwitchListTile(

                value: darkMode,

                onChanged: (value) {

                  setState(() {

                    darkMode =
                        value;
                  });
                },

                secondary:
                    const Icon(
                  Icons.dark_mode,
                ),

                title: const Text(
                  'Dark Mode',
                ),

                subtitle: const Text(
                  'Enable dark theme',
                ),
              ),
            ),

            const SizedBox(height: 30),

            /// APP INFO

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
                        const Offset(
                      0,
                      4,
                    ),
                  ),
                ],
              ),

              child: const Column(

                children: [

                  Text(

                    'Lead Management CRM',

                    style: TextStyle(

                      fontSize: 20,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    'Version 1.0.0',
                  ),

                  SizedBox(height: 10),

                  Text(
                    'Enterprise CRM MVP',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// LOGOUT BUTTON

            SizedBox(

              width: double.infinity,

              height: 55,

              child: ElevatedButton.icon(

                onPressed: () {

                  Navigator.popUntil(

                    context,

                    (route) {

                      return route
                          .isFirst;
                    },
                  );
                },

                style:
                    ElevatedButton.styleFrom(

                  backgroundColor:
                      Colors.red,

                  foregroundColor:
                      Colors.white,
                ),

                icon: const Icon(
                  Icons.logout,
                ),

                label: const Text(

                  'Logout',

                  style: TextStyle(
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget settingsTile({

    required IconData icon,

    required String title,

    required String subtitle,
  }) {

    return Container(

      margin:
          const EdgeInsets.only(
        bottom: 16,
      ),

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
                const Offset(
              0,
              4,
            ),
          ),
        ],
      ),

      child: ListTile(

        leading: Icon(icon),

        title: Text(title),

        subtitle: Text(subtitle),

        trailing: const Icon(
          Icons.arrow_forward_ios,
        ),
      ),
    );
  }
}