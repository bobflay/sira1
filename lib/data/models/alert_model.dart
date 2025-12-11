import 'package:sira/core/constants/app_constants.dart';

class AlertModel {
  final String id;
  final String clientId;
  final String? visitId;
  final String userId;
  final AlertType alertType;
  final AlertPriority priority;
  final String title;
  final String description;
  final double? latitude;
  final double? longitude;
  final String status;
  final SyncStatus syncStatus;
  final DateTime createdAt;
  final DateTime? resolvedAt;

  AlertModel({
    required this.id,
    required this.clientId,
    this.visitId,
    required this.userId,
    required this.alertType,
    required this.priority,
    required this.title,
    required this.description,
    this.latitude,
    this.longitude,
    this.status = 'pending',
    this.syncStatus = SyncStatus.pending,
    required this.createdAt,
    this.resolvedAt,
  });

  bool get isResolved => resolvedAt != null;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'clientId': clientId,
      'visitId': visitId,
      'userId': userId,
      'alertType': alertType.name,
      'priority': priority.name,
      'title': title,
      'description': description,
      'latitude': latitude,
      'longitude': longitude,
      'status': status,
      'syncStatus': syncStatus.name,
      'createdAt': createdAt.toIso8601String(),
      'resolvedAt': resolvedAt?.toIso8601String(),
    };
  }

  factory AlertModel.fromJson(Map<String, dynamic> json) {
    return AlertModel(
      id: json['id'],
      clientId: json['clientId'],
      visitId: json['visitId'],
      userId: json['userId'],
      alertType: AlertType.values.firstWhere(
        (e) => e.name == json['alertType'],
      ),
      priority: AlertPriority.values.firstWhere(
        (e) => e.name == json['priority'],
      ),
      title: json['title'],
      description: json['description'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      status: json['status'] ?? 'pending',
      syncStatus: SyncStatus.values.firstWhere(
        (e) => e.name == json['syncStatus'],
        orElse: () => SyncStatus.pending,
      ),
      createdAt: DateTime.parse(json['createdAt']),
      resolvedAt: json['resolvedAt'] != null ? DateTime.parse(json['resolvedAt']) : null,
    );
  }

  AlertModel copyWith({
    String? status,
    SyncStatus? syncStatus,
    DateTime? resolvedAt,
  }) {
    return AlertModel(
      id: id,
      clientId: clientId,
      visitId: visitId,
      userId: userId,
      alertType: alertType,
      priority: priority,
      title: title,
      description: description,
      latitude: latitude,
      longitude: longitude,
      status: status ?? this.status,
      syncStatus: syncStatus ?? this.syncStatus,
      createdAt: createdAt,
      resolvedAt: resolvedAt ?? this.resolvedAt,
    );
  }
}
