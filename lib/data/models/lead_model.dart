class LeadModel {

  final String id;

  final String name;

  final String email;

  final String phone;

  final String status;

  final String priority;

  final String assignedTo;

  final String assignedToName;

  final String createdBy;

  final String regionId;

  final String teamId;

  final String notes;

  final bool isEscalated;

  final String aiInsight;

  final DateTime createdAt;

  final DateTime updatedAt;

  final DateTime? followUpDate;

  const LeadModel({

    required this.id,

    required this.name,

    required this.email,

    required this.phone,

    required this.status,

    required this.priority,

    required this.assignedTo,

    required this.assignedToName,

    required this.createdBy,

    required this.regionId,

    required this.teamId,

    this.notes = '',

    this.isEscalated = false,

    this.aiInsight = '',

    required this.createdAt,

    required this.updatedAt,

    this.followUpDate,
  });

  /// COPY WITH

  LeadModel copyWith({

    String? status,

    String? priority,

    String? assignedTo,

    String? assignedToName,

    String? notes,

    bool? isEscalated,

    String? aiInsight,

    DateTime? updatedAt,

    DateTime? followUpDate,
  }) {

    return LeadModel(

      id: id,

      name: name,

      email: email,

      phone: phone,

      status: status ?? this.status,

      priority:
          priority ?? this.priority,

      assignedTo:
          assignedTo ??
              this.assignedTo,

      assignedToName:
          assignedToName ??
              this.assignedToName,

      createdBy: createdBy,

      regionId: regionId,

      teamId: teamId,

      notes:
          notes ?? this.notes,

      isEscalated:
          isEscalated ??
              this.isEscalated,

      aiInsight:
          aiInsight ??
              this.aiInsight,

      createdAt: createdAt,

      updatedAt:
          updatedAt ??
              this.updatedAt,

      followUpDate:
          followUpDate ??
              this.followUpDate,
    );
  }

  /// FROM MAP

  factory LeadModel.fromMap(
    Map<String, dynamic> map,
  ) {

    return LeadModel(

      id: map['id'] ?? '',

      name: map['name'] ?? '',

      email: map['email'] ?? '',

      phone: map['phone'] ?? '',

      status: map['status'] ?? '',

      priority:
          map['priority'] ?? '',

      assignedTo:
          map['assignedTo'] ?? '',

      assignedToName:
          map['assignedToName'] ??
              '',

      createdBy:
          map['createdBy'] ?? '',

      regionId:
          map['regionId'] ?? '',

      teamId:
          map['teamId'] ?? '',

      notes: map['notes'] ?? '',

      isEscalated:
          map['isEscalated'] ??
              false,

      aiInsight:
          map['aiInsight'] ?? '',

      createdAt:
          map['createdAt'] ??
              DateTime.now(),

      updatedAt:
          map['updatedAt'] ??
              DateTime.now(),

      followUpDate:
          map['followUpDate'],
    );
  }
}