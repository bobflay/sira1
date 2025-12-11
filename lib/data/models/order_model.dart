import 'package:sira/core/constants/app_constants.dart';

class ProductModel {
  final String id;
  final String name;
  final String? code;
  final String packaging;
  final PriceSegment priceSegment;
  final double basePrice;
  final bool isActive;
  final DateTime createdAt;

  ProductModel({
    required this.id,
    required this.name,
    this.code,
    required this.packaging,
    required this.priceSegment,
    required this.basePrice,
    this.isActive = true,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'code': code,
      'packaging': packaging,
      'priceSegment': priceSegment.name,
      'basePrice': basePrice,
      'isActive': isActive,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      code: json['code'],
      packaging: json['packaging'],
      priceSegment: PriceSegment.values.firstWhere(
        (e) => e.name == json['priceSegment'],
      ),
      basePrice: json['basePrice'],
      isActive: json['isActive'] ?? true,
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

class OrderItemModel {
  final String id;
  final String orderId;
  final String productId;
  final int quantity;
  final double unitPrice;
  final double totalPrice;
  final String? notes;

  OrderItemModel({
    required this.id,
    required this.orderId,
    required this.productId,
    required this.quantity,
    required this.unitPrice,
    required this.totalPrice,
    this.notes,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'orderId': orderId,
      'productId': productId,
      'quantity': quantity,
      'unitPrice': unitPrice,
      'totalPrice': totalPrice,
      'notes': notes,
    };
  }

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      id: json['id'],
      orderId: json['orderId'],
      productId: json['productId'],
      quantity: json['quantity'],
      unitPrice: json['unitPrice'],
      totalPrice: json['totalPrice'],
      notes: json['notes'],
    );
  }

  OrderItemModel copyWith({
    int? quantity,
    double? unitPrice,
    String? notes,
  }) {
    final newQuantity = quantity ?? this.quantity;
    final newUnitPrice = unitPrice ?? this.unitPrice;

    return OrderItemModel(
      id: id,
      orderId: orderId,
      productId: productId,
      quantity: newQuantity,
      unitPrice: newUnitPrice,
      totalPrice: newQuantity * newUnitPrice,
      notes: notes ?? this.notes,
    );
  }
}

class OrderModel {
  final String id;
  final String orderNumber;
  final String clientId;
  final String? visitId;
  final String userId;
  final OrderStatus status;
  final double totalAmount;
  final String? notes;
  final SyncStatus syncStatus;
  final DateTime createdAt;
  final DateTime? submittedAt;
  final List<OrderItemModel> items;

  OrderModel({
    required this.id,
    required this.orderNumber,
    required this.clientId,
    this.visitId,
    required this.userId,
    this.status = OrderStatus.draft,
    this.totalAmount = 0.0,
    this.notes,
    this.syncStatus = SyncStatus.pending,
    required this.createdAt,
    this.submittedAt,
    this.items = const [],
  });

  int get totalItems => items.fold(0, (sum, item) => sum + item.quantity);

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'orderNumber': orderNumber,
      'clientId': clientId,
      'visitId': visitId,
      'userId': userId,
      'status': status.name,
      'totalAmount': totalAmount,
      'notes': notes,
      'syncStatus': syncStatus.name,
      'createdAt': createdAt.toIso8601String(),
      'submittedAt': submittedAt?.toIso8601String(),
      'items': items.map((item) => item.toJson()).toList(),
    };
  }

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      orderNumber: json['orderNumber'],
      clientId: json['clientId'],
      visitId: json['visitId'],
      userId: json['userId'],
      status: OrderStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => OrderStatus.draft,
      ),
      totalAmount: json['totalAmount'],
      notes: json['notes'],
      syncStatus: SyncStatus.values.firstWhere(
        (e) => e.name == json['syncStatus'],
        orElse: () => SyncStatus.pending,
      ),
      createdAt: DateTime.parse(json['createdAt']),
      submittedAt: json['submittedAt'] != null ? DateTime.parse(json['submittedAt']) : null,
      items: json['items'] != null
          ? (json['items'] as List).map((item) => OrderItemModel.fromJson(item)).toList()
          : [],
    );
  }

  OrderModel copyWith({
    OrderStatus? status,
    double? totalAmount,
    String? notes,
    SyncStatus? syncStatus,
    DateTime? submittedAt,
    List<OrderItemModel>? items,
  }) {
    return OrderModel(
      id: id,
      orderNumber: orderNumber,
      clientId: clientId,
      visitId: visitId,
      userId: userId,
      status: status ?? this.status,
      totalAmount: totalAmount ?? this.totalAmount,
      notes: notes ?? this.notes,
      syncStatus: syncStatus ?? this.syncStatus,
      createdAt: createdAt,
      submittedAt: submittedAt ?? this.submittedAt,
      items: items ?? this.items,
    );
  }
}
