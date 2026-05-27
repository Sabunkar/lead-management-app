// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import '../../data/models/lead_model.dart';

class AddLeadScreen
    extends StatefulWidget {

  const AddLeadScreen({
    super.key,
  });

  @override
  State<AddLeadScreen>
      createState() =>
          _AddLeadScreenState();
}

class _AddLeadScreenState
    extends State<AddLeadScreen> {

  final nameController =
      TextEditingController();

  final emailController =
      TextEditingController();

  final phoneController =
      TextEditingController();

  String selectedPriority =
      'Medium';

  void saveLead() {

    final newLead = LeadModel(

      id:
          DateTime.now()
              .millisecondsSinceEpoch
              .toString(),

      name:
          nameController.text,

      email:
          emailController.text,

      phone:
          phoneController.text,

      status: 'New',

      priority:
          selectedPriority,

      assignedTo: '5',

      assignedToName:
          'Field Executive',

      createdBy: '1',

      regionId: 'north',

      teamId: 'team_1',

      createdAt:
          DateTime.now(),

      updatedAt:
          DateTime.now(),
    );

    Navigator.pop(
      context,
      newLead,
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title:
            const Text(
          'Add Lead',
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

            TextField(

              controller:
                  nameController,

              decoration:
                  const InputDecoration(
                labelText:
                    'Customer Name',
              ),
            ),

            const SizedBox(height: 20),

            TextField(

              controller:
                  emailController,

              decoration:
                  const InputDecoration(
                labelText: 'Email',
              ),
            ),

            const SizedBox(height: 20),

            TextField(

              controller:
                  phoneController,

              decoration:
                  const InputDecoration(
                labelText: 'Phone',
              ),
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField(

              initialValue:
                  selectedPriority,

              items: const [

                DropdownMenuItem(
                  value: 'High',
                  child: Text(
                    'High',
                  ),
                ),

                DropdownMenuItem(
                  value: 'Medium',
                  child: Text(
                    'Medium',
                  ),
                ),

                DropdownMenuItem(
                  value: 'Low',
                  child: Text(
                    'Low',
                  ),
                ),
              ],

              onChanged: (value) {

                setState(() {

                  selectedPriority =
                      value!;
                });
              },

              decoration:
                  const InputDecoration(
                labelText:
                    'Priority',
              ),
            ),

            const Spacer(),

            SizedBox(

              width: double.infinity,

              height: 55,

              child:
                  ElevatedButton(

                onPressed:
                    saveLead,

                style:
                    ElevatedButton
                        .styleFrom(

                  backgroundColor:
                      Colors.blue,

                  foregroundColor:
                      Colors.white,
                ),

                child: const Text(

                  'Create Lead',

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