import 'package:sira/core/constants/app_constants.dart';

class VisitModel {
  final String id;
  final String clientId;
  final String userId;
  final String? routeItemId;
  final DateTime startTime;
  final DateTime? endTime;
  final double startLatitude;
  final double startLongitude;
  final double? endLatitude;
  final double? endLongitude;
  final bool managerPresent;
  final String? comments;
  final List<String>? ruptures;
  final String? competitorActivity;
  final SyncStatus syncStatus;
  final DateTime createdAt;

  VisitModel({
    required this.id,
    required this.clientId,
    required this.userId,
    this.routeItemId,
    required this.startTime,
    this.endTime,
    required this.startLatitude,
    required this.startLongitude,
    this.endLatitude,
    this.endLongitude,
    this.managerPresent = false,
    this.comments,
    this.ruptures,
    this.competitorActivity,
    this.syncStatus = SyncStatus.pending,
    required this.createdAt,
  });

  bool get isCompleted => endTime != null;

  Duration? get duration {
    if (endTime == null) return null;
    return endTime!.difference(startTime);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'clientId': clientId,
      'userId': userId,
      'routeItemId': routeItemId,
      'startTime': startTime.toIso8601String(),
      'endTime': endTime?.toIso8601String(),
      'startLatitude': startLatitude,
      'startLongitude': startLongitude,
      'endLatitude': endLatitude,
      'endLongitude': endLongitude,
      'managerPresent': managerPresent,
      'comments': comments,
      'ruptures': ruptures,
      'competitorActivity': competitorActivity,
      'syncStatus': syncStatus.name,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory VisitModel.fromJson(Map<String, dynamic> json) {
    return VisitModel(
      id: json['id'],
      clientId: json['clientId'],
      userId: json['userId'],
      routeItemId: json['routeItemId'],
      startTime: DateTime.parse(json['startTime']),
      endTime: json['endTime'] != null ? DateTime.parse(json['endTime']) : null,
      startLatitude: json['startLatitude'],
      startLongitude: json['startLongitude'],
      endLatitude: json['endLatitude'],
      endLongitude: json['endLongitude'],
      managerPresent: json['managerPresent'] ?? false,
      comments: json['comments'],
      ruptures: json['ruptures'] != null ? List<String>.from(json['ruptures']) : null,
      competitorActivity: json['competitorActivity'],
      syncStatus: SyncStatus.values.firstWhere(
        (e) => e.name == json['syncStatus'],
        orElse: () => SyncStatus.pending,
      ),
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  VisitModel copyWith({
    DateTime? endTime,
    double? endLatitude,
    double? endLongitude,
    bool? managerPresent,
    String? comments,
    List<String>? ruptures,
    String? competitorActivity,
    SyncStatus? syncStatus,
  }) {
    return VisitModel(
      id: id,
      clientId: clientId,
      userId: userId,
      routeItemId: routeItemId,
      startTime: startTime,
      endTime: endTime ?? this.endTime,
      startLatitude: startLatitude,
      startLongitude: startLongitude,
      endLatitude: endLatitude ?? this.endLatitude,
      endLongitude: endLongitude ?? this.endLongitude,
      managerPresent: managerPresent ?? this.managerPresent,
      comments: comments ?? this.comments,
      ruptures: ruptures ?? this.ruptures,
      competitorActivity: competitorActivity ?? this.competitorActivity,
      syncStatus: syncStatus ?? this.syncStatus,
      createdAt: createdAt,
    );
  }
}
