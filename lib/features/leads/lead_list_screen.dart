// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/user_model.dart';

import '../../providers/lead_provider.dart';

import '../leads/lead_detail_screen.dart';

class LeadListScreen
    extends ConsumerStatefulWidget {

  final UserModel user;

  const LeadListScreen({

    super.key,

    required this.user,
  });

  @override
  ConsumerState<LeadListScreen>
      createState() =>
          _LeadListScreenState();
}

class _LeadListScreenState
    extends ConsumerState<LeadListScreen> {

  String searchQuery = '';

  String selectedFilter = 'All';

  final TextEditingController
      searchController =
      TextEditingController();

  @override
  void dispose() {

    searchController.dispose();

    super.dispose();
  }

  Color getStatusColor(
    String status,
  ) {

    switch (status) {

      case 'New':
        return Colors.blue;

      case 'Interested':
        return Colors.orange;

      case 'Converted':
        return Colors.green;

      case 'Contacted':
        return Colors.purple;

      case 'Lost':
        return Colors.red;

      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {

    final leads =
        ref.watch(leadProvider);

    /// ROLE-BASED FILTERING

    final roleFiltered =
        widget.user.role == 'admin'

            ? leads

            : widget.user.role ==
                    'team_lead'

                ? leads.where((lead) {

                    return lead.teamId ==
                        widget.user.teamId;

                  }).toList()

                : leads.where((lead) {

                    return lead
                            .assignedTo ==
                        widget.user.id;

                  }).toList();

    /// SEARCH + STATUS FILTER

    final filteredLeads =
        roleFiltered.where((lead) {

      final matchesSearch =
          searchQuery.isEmpty ||

              lead.name
                  .toLowerCase()
                  .contains(
                    searchQuery
                        .toLowerCase(),
                  ) ||

              lead.email
                  .toLowerCase()
                  .contains(
                    searchQuery
                        .toLowerCase(),
                  );

      final matchesFilter =
          selectedFilter == 'All' ||

              lead.status ==
                  selectedFilter;

      return matchesSearch &&
          matchesFilter;

    }).toList();

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          'Leads',
        ),

        backgroundColor:
            Colors.blue,

        foregroundColor:
            Colors.white,
      ),

      body: Column(

        children: [

          /// SEARCH + FILTER BAR

          Container(

            color: Colors.blue
                .shade50,

            padding:
                const EdgeInsets.all(
              16,
            ),

            child: Column(

              children: [

                /// SEARCH FIELD

                TextField(

                  controller:
                      searchController,

                  onChanged: (value) {

                    setState(() {

                      searchQuery =
                          value;
                    });
                  },

                  decoration:
                      InputDecoration(

                    hintText:
                        'Search by name or email...',

                    prefixIcon:
                        const Icon(
                      Icons.search,
                    ),

                    suffixIcon:
                        searchQuery
                                .isNotEmpty

                            ? IconButton(

                                icon:
                                    const Icon(
                                  Icons
                                      .clear,
                                ),

                                onPressed:
                                    () {

                                  searchController
                                      .clear();

                                  setState(
                                    () {

                                      searchQuery =
                                          '';
                                    },
                                  );
                                },
                              )

                            : null,

                    filled: true,

                    fillColor:
                        Colors.white,

                    border:
                        OutlineInputBorder(

                      borderRadius:
                          BorderRadius
                              .circular(
                        14,
                      ),

                      borderSide:
                          BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(
                    height: 12),

                /// STATUS FILTER CHIPS

                SingleChildScrollView(

                  scrollDirection:
                      Axis.horizontal,

                  child: Row(

                    children: [

                      'All',
                      'New',
                      'Contacted',
                      'Interested',
                      'Converted',
                      'Lost',

                    ].map((status) {

                      final isSelected =
                          selectedFilter ==
                              status;

                      return Padding(

                        padding:
                            const EdgeInsets
                                .only(
                          right: 8,
                        ),

                        child:
                            FilterChip(

                          label: Text(
                            status,
                          ),

                          selected:
                              isSelected,

                          onSelected:
                              (_) {

                            setState(
                              () {

                                selectedFilter =
                                    status;
                              },
                            );
                          },

                          selectedColor:
                              Colors.blue,

                          labelStyle:
                              TextStyle(

                            color:
                                isSelected

                                    ? Colors
                                        .white

                                    : Colors
                                        .black87,

                            fontWeight:
                                isSelected

                                    ? FontWeight
                                        .bold

                                    : FontWeight
                                        .normal,
                          ),

                          checkmarkColor:
                              Colors.white,
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),

          /// RESULTS COUNT

          Padding(

            padding:
                const EdgeInsets.symmetric(

              horizontal: 16,

              vertical: 8,
            ),

            child: Row(

              children: [

                Text(

                  '${filteredLeads.length} lead${filteredLeads.length == 1 ? '' : 's'} found',

                  style: TextStyle(

                    color:
                        Colors.grey.shade600,

                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          /// LEAD LIST

          Expanded(

            child: filteredLeads
                    .isEmpty

                ? Center(

                    child: Column(

                      mainAxisAlignment:
                          MainAxisAlignment
                              .center,

                      children: [

                        Icon(

                          Icons
                              .search_off,

                          size: 64,

                          color:
                              Colors.grey
                                  .shade400,
                        ),

                        const SizedBox(
                            height: 16),

                        Text(

                          'No leads found',

                          style:
                              TextStyle(

                            fontSize: 18,

                            color:
                                Colors.grey
                                    .shade500,

                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),

                        const SizedBox(
                            height: 8),

                        Text(

                          'Try adjusting your search or filter',

                          style:
                              TextStyle(

                            color:
                                Colors.grey
                                    .shade400,
                          ),
                        ),
                      ],
                    ),
                  )

                : ListView.builder(

                    padding:
                        const EdgeInsets
                            .all(16),

                    itemCount:
                        filteredLeads
                            .length,

                    itemBuilder:
                        (context, index) {

                      final lead =
                          filteredLeads[
                              index];

                      return Container(

                        margin:
                            const EdgeInsets
                                .only(
                          bottom: 16,
                        ),

                        decoration:
                            BoxDecoration(

                          color:
                              Colors.white,

                          borderRadius:
                              BorderRadius
                                  .circular(
                            20,
                          ),

                          boxShadow: [

                            BoxShadow(

                              color: Colors
                                  .black
                                  .withValues(
                                alpha:
                                    0.05,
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

                        child: ListTile(

                          contentPadding:
                              const EdgeInsets
                                  .all(
                            20,
                          ),

                          title: Text(

                            lead.name,

                            style:
                                const TextStyle(

                              fontWeight:
                                  FontWeight
                                      .bold,

                              fontSize: 18,
                            ),
                          ),

                          subtitle:
                              Padding(

                            padding:
                                const EdgeInsets
                                    .only(
                              top: 10,
                            ),

                            child: Column(

                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,

                              children: [

                                Text(
                                  lead.email,
                                ),

                                const SizedBox(
                                    height:
                                        6),

                                Text(
                                  lead.phone,
                                ),

                                const SizedBox(
                                    height:
                                        10),

                                Row(

                                  children: [

                                    Container(

                                      padding:
                                          const EdgeInsets
                                              .symmetric(

                                        horizontal:
                                            12,

                                        vertical:
                                            6,
                                      ),

                                      decoration:
                                          BoxDecoration(

                                        color:
                                            getStatusColor(
                                          lead.status,
                                        ),

                                        borderRadius:
                                            BorderRadius
                                                .circular(
                                          20,
                                        ),
                                      ),

                                      child:
                                          Text(

                                        lead.status,

                                        style:
                                            const TextStyle(

                                          color:
                                              Colors
                                                  .white,

                                          fontWeight:
                                              FontWeight
                                                  .bold,
                                        ),
                                      ),
                                    ),

                                    if (lead
                                        .isEscalated) ...[

                                      const SizedBox(
                                          width:
                                              8),

                                      Container(

                                        padding:
                                            const EdgeInsets
                                                .symmetric(

                                          horizontal:
                                              10,

                                          vertical:
                                              6,
                                        ),

                                        decoration:
                                            BoxDecoration(

                                          color:
                                              Colors
                                                  .red
                                                  .shade100,

                                          borderRadius:
                                              BorderRadius
                                                  .circular(
                                            20,
                                          ),
                                        ),

                                        child:
                                            const Row(

                                          children: [

                                            Icon(

                                              Icons
                                                  .warning,

                                              color:
                                                  Colors
                                                      .red,

                                              size:
                                                  14,
                                            ),

                                            SizedBox(
                                                width:
                                                    4),

                                            Text(

                                              'Escalated',

                                              style:
                                                  TextStyle(

                                                color:
                                                    Colors
                                                        .red,

                                                fontWeight:
                                                    FontWeight
                                                        .bold,

                                                fontSize:
                                                    12,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ],
                            ),
                          ),

                          trailing:
                              const Icon(
                            Icons
                                .arrow_forward_ios,
                          ),

                          onTap: () {

                            Navigator.push(

                              context,

                              MaterialPageRoute(

                                builder:
                                    (_) {

                                  return LeadDetailScreen(
                                    lead:
                                        lead,
                                  );
                                },
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}