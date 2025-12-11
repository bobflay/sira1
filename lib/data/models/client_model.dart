import 'package:sira/core/constants/app_constants.dart';

class ClientModel {
  final String id;
  final String name;
  final String? code;
  final BusinessType businessType;
  final ClientCategory category;
  final VisitFrequency visitFrequency;
  final String zone;
  final String address;
  final String? addressDetails;
  final double latitude;
  final double longitude;
  final String? phone;
  final String? whatsapp;
  final String? email;
  final String? contactPerson;
  final String? managerIdCard;
  final String? rccmDocument;
  final String? otherDocuments;
  final List<String>? facadePhotos;
  final List<String>? shelfPhotos;
  final List<String>? otherPhotos;
  final String? notes;
  final bool isActive;
  final String userId;
  final SyncStatus syncStatus;
  final DateTime createdAt;
  final DateTime updatedAt;

  ClientModel({
    required this.id,
    required this.name,
    this.code,
    required this.businessType,
    required this.category,
    required this.visitFrequency,
    required this.zone,
    required this.address,
    this.addressDetails,
    required this.latitude,
    required this.longitude,
    this.phone,
    this.whatsapp,
    this.email,
    this.contactPerson,
    this.managerIdCard,
    this.rccmDocument,
    this.otherDocuments,
    this.facadePhotos,
    this.shelfPhotos,
    this.otherPhotos,
    this.notes,
    this.isActive = true,
    required this.userId,
    this.syncStatus = SyncStatus.pending,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'code': code,
      'businessType': businessType.name,
      'category': category.name,
      'visitFrequency': visitFrequency.name,
      'zone': zone,
      'address': address,
      'addressDetails': addressDetails,
      'latitude': latitude,
      'longitude': longitude,
      'phone': phone,
      'whatsapp': whatsapp,
      'email': email,
      'contactPerson': contactPerson,
      'managerIdCard': managerIdCard,
      'rccmDocument': rccmDocument,
      'otherDocuments': otherDocuments,
      'facadePhotos': facadePhotos,
      'shelfPhotos': shelfPhotos,
      'otherPhotos': otherPhotos,
      'notes': notes,
      'isActive': isActive,
      'userId': userId,
      'syncStatus': syncStatus.name,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory ClientModel.fromJson(Map<String, dynamic> json) {
    return ClientModel(
      id: json['id'],
      name: json['name'],
      code: json['code'],
      businessType: BusinessType.values.firstWhere(
        (e) => e.name == json['businessType'],
      ),
      category: ClientCategory.values.firstWhere(
        (e) => e.name == json['category'],
      ),
      visitFrequency: VisitFrequency.values.firstWhere(
        (e) => e.name == json['visitFrequency'],
      ),
      zone: json['zone'],
      address: json['address'],
      addressDetails: json['addressDetails'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      phone: json['phone'],
      whatsapp: json['whatsapp'],
      email: json['email'],
      contactPerson: json['contactPerson'],
      managerIdCard: json['managerIdCard'],
      rccmDocument: json['rccmDocument'],
      otherDocuments: json['otherDocuments'],
      facadePhotos: json['facadePhotos'] != null ? List<String>.from(json['facadePhotos']) : null,
      shelfPhotos: json['shelfPhotos'] != null ? List<String>.from(json['shelfPhotos']) : null,
      otherPhotos: json['otherPhotos'] != null ? List<String>.from(json['otherPhotos']) : null,
      notes: json['notes'],
      isActive: json['isActive'] ?? true,
      userId: json['userId'],
      syncStatus: SyncStatus.values.firstWhere(
        (e) => e.name == json['syncStatus'],
        orElse: () => SyncStatus.pending,
      ),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  ClientModel copyWith({
    String? name,
    String? code,
    BusinessType? businessType,
    ClientCategory? category,
    VisitFrequency? visitFrequency,
    String? zone,
    String? address,
    String? addressDetails,
    double? latitude,
    double? longitude,
    String? phone,
    String? whatsapp,
    String? email,
    String? contactPerson,
    String? managerIdCard,
    String? rccmDocument,
    String? otherDocuments,
    List<String>? facadePhotos,
    List<String>? shelfPhotos,
    List<String>? otherPhotos,
    String? notes,
    bool? isActive,
    SyncStatus? syncStatus,
    DateTime? updatedAt,
  }) {
    return ClientModel(
      id: id,
      name: name ?? this.name,
      code: code ?? this.code,
      businessType: businessType ?? this.businessType,
      category: category ?? this.category,
      visitFrequency: visitFrequency ?? this.visitFrequency,
      zone: zone ?? this.zone,
      address: address ?? this.address,
      addressDetails: addressDetails ?? this.addressDetails,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      phone: phone ?? this.phone,
      whatsapp: whatsapp ?? this.whatsapp,
      email: email ?? this.email,
      contactPerson: contactPerson ?? this.contactPerson,
      managerIdCard: managerIdCard ?? this.managerIdCard,
      rccmDocument: rccmDocument ?? this.rccmDocument,
      otherDocuments: otherDocuments ?? this.otherDocuments,
      facadePhotos: facadePhotos ?? this.facadePhotos,
      shelfPhotos: shelfPhotos ?? this.shelfPhotos,
      otherPhotos: otherPhotos ?? this.otherPhotos,
      notes: notes ?? this.notes,
      isActive: isActive ?? this.isActive,
      userId: userId,
      syncStatus: syncStatus ?? this.syncStatus,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
