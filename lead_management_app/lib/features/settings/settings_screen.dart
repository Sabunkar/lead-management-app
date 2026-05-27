import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/routes/app_routes.dart';

import '../../data/models/user_model.dart';

class SettingsScreen
    extends StatelessWidget {

  final UserModel user;

  const SettingsScreen({

    super.key,

    required this.user,
  });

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

      body: Padding(

        padding:
            const EdgeInsets.all(20),

        child: Column(

          children: [

            Container(

              width: double.infinity,

              padding:
                  const EdgeInsets.all(
                20,
              ),

              decoration: BoxDecoration(

                color:
                    Colors.blue,

                borderRadius:
                    BorderRadius.circular(
                  20,
                ),
              ),

              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                children: [

                  Text(

                    user.name,

                    style:
                        const TextStyle(

                      color:
                          Colors.white,

                      fontSize: 28,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(

                    user.email,

                    style:
                        const TextStyle(

                      color:
                          Colors.white70,

                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(

                    user.role
                        .toUpperCase(),

                    style:
                        const TextStyle(

                      color:
                          Colors.white,

                      fontSize: 16,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            SizedBox(

              width: double.infinity,

              height: 55,

              child:
                  ElevatedButton.icon(

                onPressed: () {

                  context.go(
                    AppRoutes.login,
                  );
                },

                style:
                    ElevatedButton
                        .styleFrom(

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
}