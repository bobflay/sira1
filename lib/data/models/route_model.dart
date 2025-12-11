import 'package:sira/core/constants/app_constants.dart';
import 'package:sira/data/models/client_model.dart';

class RouteItemModel {
  final String id;
  final String routeId;
  final String clientId;
  final int sequenceOrder;
  final VisitStatus status;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final ClientModel? client; // Populated when needed

  RouteItemModel({
    required this.id,
    required this.routeId,
    required this.clientId,
    required this.sequenceOrder,
    this.status = VisitStatus.todo,
    this.startedAt,
    this.completedAt,
    this.client,
  });

  bool get isCompleted => status == VisitStatus.done;
  bool get isInProgress => status == VisitStatus.inProgress;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'routeId': routeId,
      'clientId': clientId,
      'sequenceOrder': sequenceOrder,
      'status': status.name,
      'startedAt': startedAt?.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
    };
  }

  factory RouteItemModel.fromJson(Map<String, dynamic> json) {
    return RouteItemModel(
      id: json['id'],
      routeId: json['routeId'],
      clientId: json['clientId'],
      sequenceOrder: json['sequenceOrder'],
      status: VisitStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => VisitStatus.todo,
      ),
      startedAt: json['startedAt'] != null ? DateTime.parse(json['startedAt']) : null,
      completedAt: json['completedAt'] != null ? DateTime.parse(json['completedAt']) : null,
    );
  }

  RouteItemModel copyWith({
    VisitStatus? status,
    DateTime? startedAt,
    DateTime? completedAt,
    ClientModel? client,
  }) {
    return RouteItemModel(
      id: id,
      routeId: routeId,
      clientId: clientId,
      sequenceOrder: sequenceOrder,
      status: status ?? this.status,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      client: client ?? this.client,
    );
  }
}

class RouteModel {
  final String id;
  final String userId;
  final DateTime routeDate;
  final bool isOptimized;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<RouteItemModel> items;

  RouteModel({
    required this.id,
    required this.userId,
    required this.routeDate,
    this.isOptimized = false,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
    this.items = const [],
  });

  int get totalStops => items.length;
  int get completedStops => items.where((item) => item.isCompleted).length;
  int get remainingStops => totalStops - completedStops;
  double get progress => totalStops > 0 ? completedStops / totalStops : 0.0;

  RouteItemModel? get currentStop {
    return items.firstWhere(
      (item) => item.status == VisitStatus.inProgress,
      orElse: () => items.firstWhere(
        (item) => item.status == VisitStatus.todo,
        orElse: () => items.first,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'routeDate': routeDate.toIso8601String(),
      'isOptimized': isOptimized,
      'notes': notes,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'items': items.map((item) => item.toJson()).toList(),
    };
  }

  factory RouteModel.fromJson(Map<String, dynamic> json) {
    return RouteModel(
      id: json['id'],
      userId: json['userId'],
      routeDate: DateTime.parse(json['routeDate']),
      isOptimized: json['isOptimized'] ?? false,
      notes: json['notes'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      items: json['items'] != null
          ? (json['items'] as List).map((item) => RouteItemModel.fromJson(item)).toList()
          : [],
    );
  }

  RouteModel copyWith({
    bool? isOptimized,
    String? notes,
    DateTime? updatedAt,
    List<RouteItemModel>? items,
  }) {
    return RouteModel(
      id: id,
      userId: userId,
      routeDate: routeDate,
      isOptimized: isOptimized ?? this.isOptimized,
      notes: notes ?? this.notes,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      items: items ?? this.items,
    );
  }
}
