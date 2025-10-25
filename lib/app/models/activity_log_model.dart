import 'package:cloud_firestore/cloud_firestore.dart';

enum ActivityType { create, update, delete }

class ActivityLogModel {
  final String idLog;
  final String userId;
  final String userRole;
  final ActivityType activityType;
  final String collectionName;
  final String documentId;
  final Map<String, dynamic> oldData;
  final Map<String, dynamic> newData;
  final DateTime timestamp;
  
  ActivityLogModel({
    required this.idLog,
    required this.userId,
    required this.userRole,
    required this.activityType,
    required this.collectionName,
    required this.documentId,
    required this.oldData,
    required this.newData,
    required this.timestamp,
  });

  factory ActivityLogModel.fromMap(Map<String, dynamic> map, String id) {
    return ActivityLogModel(
      idLog: id,
      userId: map['user_id'] ?? '',
      userRole: map['user_role'] ?? '',
      activityType: _stringToActivityType(map['activity_type'] ?? 'create'),
      collectionName: map['collection_name'] ?? '',
      documentId: map['document_id'] ?? '',
      oldData: Map<String, dynamic>.from(map['old_data'] ?? {}),
      newData: Map<String, dynamic>.from(map['new_data'] ?? {}),
      timestamp: map['timestamp'] != null 
          ? (map['timestamp'] as Timestamp).toDate()
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'user_id': userId,
      'user_role': userRole,
      'activity_type': _activityTypeToString(activityType),
      'collection_name': collectionName,
      'document_id': documentId,
      'old_data': oldData,
      'new_data': newData,
      'timestamp': Timestamp.fromDate(timestamp),
    };
  }

  static ActivityType _stringToActivityType(String str) {
    switch (str.toLowerCase()) {
      case 'update':
        return ActivityType.update;
      case 'delete':
        return ActivityType.delete;
      default:
        return ActivityType.create;
    }
  }

  static String _activityTypeToString(ActivityType type) {
    switch (type) {
      case ActivityType.update:
        return 'update';
      case ActivityType.delete:
        return 'delete';
      default:
        return 'create';
    }
  }
}