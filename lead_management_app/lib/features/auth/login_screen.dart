import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';

import '../../core/routes/app_routes.dart';

import '../../data/mock/mock_users.dart';
import '../../data/models/user_model.dart';

class LoginScreen
    extends StatefulWidget {

  const LoginScreen({
    super.key,
  });

  @override
  State<LoginScreen>
      createState() =>
          _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  bool isLoading = false;

  Future<void> login() async {

    setState(() {

      isLoading = true;
    });

    await Future.delayed(
      const Duration(seconds: 1),
    );

    UserModel? matchedUser;

    try {

      matchedUser =
          MockUsers.users.firstWhere(

        (user) {

          return user.email
                  .toLowerCase() ==
              emailController.text
                  .trim()
                  .toLowerCase();
        },
      );

    } catch (e) {

      matchedUser = null;
    }

    setState(() {

      isLoading = false;
    });

    if (matchedUser == null) {

      if (mounted) {

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(

          const SnackBar(

            behavior:
                SnackBarBehavior
                    .floating,

            content: Text(
              'User not found',
            ),
          ),
        );
      }

      return;
    }

    if (mounted) {

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(

        SnackBar(

          behavior:
              SnackBarBehavior
                  .floating,

          backgroundColor:
              Colors.green,

          content: Text(
            'Welcome ${matchedUser.name}',
          ),
        ),
      );

      context.go(

        AppRoutes.mainNavigation,

        extra: matchedUser,
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      resizeToAvoidBottomInset:
          true,

      backgroundColor:
          const Color(0xFFF5F7FB),

      body: SafeArea(

        child: SingleChildScrollView(

          padding:
              const EdgeInsets.all(
            24,
          ),

          child: ConstrainedBox(

            constraints: BoxConstraints(

              minHeight:
                  MediaQuery.of(context)
                          .size
                          .height -
                      100,
            ),

            child: IntrinsicHeight(

              child: Column(

                mainAxisAlignment:
                    MainAxisAlignment
                        .center,

                children: [

                  const Icon(

                    Icons.business_center,

                    size: 90,

                    color: Colors.blue,
                  ),

                  const SizedBox(
                      height: 20),

                  const Text(

                    'Lead Management',

                    textAlign:
                        TextAlign.center,

                    style: TextStyle(

                      fontSize: 30,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                      height: 10),

                  Text(

                    'Role-Based CRM Login',

                    textAlign:
                        TextAlign.center,

                    style: TextStyle(

                      color:
                          Colors.grey
                              .shade600,

                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(
                      height: 40),

                  /// EMAIL FIELD

                  TextField(

                    controller:
                        emailController,

                    decoration:
                        InputDecoration(

                      hintText:
                          'Enter Email',

                      prefixIcon:
                          const Icon(
                        Icons.email,
                      ),

                      filled: true,

                      fillColor:
                          Colors.white,

                      border:
                          OutlineInputBorder(

                        borderRadius:
                            BorderRadius.circular(
                          20,
                        ),

                        borderSide:
                            BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(
                      height: 16),

                  /// PASSWORD FIELD

                  TextField(

                    controller:
                        passwordController,

                    obscureText: true,

                    decoration:
                        InputDecoration(

                      hintText:
                          'Password',

                      prefixIcon:
                          const Icon(
                        Icons.lock,
                      ),

                      filled: true,

                      fillColor:
                          Colors.white,

                      border:
                          OutlineInputBorder(

                        borderRadius:
                            BorderRadius.circular(
                          20,
                        ),

                        borderSide:
                            BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(
                      height: 24),

                  /// LOGIN BUTTON

                  SizedBox(

                    width: double.infinity,

                    height: 52,

                    child:
                        ElevatedButton(

                      onPressed:
                          isLoading
                              ? null
                              : login,

                      style:
                          ElevatedButton
                              .styleFrom(

                        backgroundColor:
                            Colors.blue,

                        foregroundColor:
                            Colors.white,

                        shape:
                            RoundedRectangleBorder(

                          borderRadius:
                              BorderRadius.circular(
                            20,
                          ),
                        ),
                      ),

                      child: isLoading

                          ? const SizedBox(

                              height: 22,

                              width: 22,

                              child:
                                  CircularProgressIndicator(

                                color:
                                    Colors.white,

                                strokeWidth:
                                    2.5,
                              ),
                            )

                          : const Text(

                              'Login',

                              style:
                                  TextStyle(

                                fontSize: 18,

                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),
                    ),
                  ),

                  const SizedBox(
                      height: 24),

                  /// DEMO USERS

                  Container(

                    width:
                        double.infinity,

                    padding:
                        const EdgeInsets.all(
                      18,
                    ),

                    decoration:
                        BoxDecoration(

                      color:
                          Colors.white,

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

                          blurRadius:
                              10,

                          offset:
                              const Offset(
                            0,
                            4,
                          ),
                        ),
                      ],
                    ),

                    child: const Column(

                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                      children: [

                        Text(

                          'Demo Logins',

                          style:
                              TextStyle(

                            fontWeight:
                                FontWeight
                                    .bold,

                            fontSize: 18,
                          ),
                        ),

                        SizedBox(
                            height: 12),

                        Text(
                          'admin@gmail.com',
                        ),

                        SizedBox(height: 6),

                        Text(
                          'lead@gmail.com',
                        ),

                        SizedBox(height: 6),

                        Text(
                          'field@gmail.com',
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}