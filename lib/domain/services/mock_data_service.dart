import 'package:sira/core/constants/app_constants.dart';
import 'package:sira/data/models/client_model.dart';
import 'package:sira/data/models/order_model.dart';
import 'package:sira/data/models/route_model.dart';
import 'package:sira/data/models/alert_model.dart';
import 'package:uuid/uuid.dart';

class MockDataService {
  static const _uuid = Uuid();

  // Mock clients/boutiques
  static List<ClientModel> getMockClients() {
    final now = DateTime.now();
    return [
      ClientModel(
        id: 'client-001',
        name: 'Supermarché SOCOCE',
        code: 'EP001',
        businessType: BusinessType.supermarche,
        category: ClientCategory.a,
        visitFrequency: VisitFrequency.daily,
        zone: 'Abidjan Nord',
        address: 'Boulevard de la République, Plateau',
        latitude: 5.3206,
        longitude: -4.0143,
        phone: '+225 27 20 12 34 56',
        contactPerson: 'Kouassi Yao',
        notes: 'Client important, bon payeur',
        isActive: true,
        userId: '1',
        syncStatus: SyncStatus.success,
        createdAt: now,
        updatedAt: now,
      ),
      ClientModel(
        id: 'client-002',
        name: 'Boutique Prosuma',
        code: 'SP002',
        businessType: BusinessType.boutique,
        category: ClientCategory.a,
        visitFrequency: VisitFrequency.daily,
        zone: 'Abidjan Sud',
        address: 'Avenue Chardy, Marcory',
        latitude: 5.2869,
        longitude: -3.9926,
        phone: '+225 27 21 23 45 67',
        contactPerson: 'Bamba Adama',
        notes: 'Demande souvent des promotions',
        isActive: true,
        userId: '1',
        syncStatus: SyncStatus.success,
        createdAt: now,
        updatedAt: now,
      ),
      ClientModel(
        id: 'client-003',
        name: 'Alimentation Générale Chez Monique',
        code: 'AG003',
        businessType: BusinessType.demiGrossiste,
        category: ClientCategory.b,
        visitFrequency: VisitFrequency.weekly,
        zone: 'Abidjan Nord',
        address: 'Quartier Cocody, Abidjan',
        latitude: 5.3500,
        longitude: -3.9870,
        phone: '+225 27 22 34 56 78',
        contactPerson: 'Traoré Monique',
        isActive: true,
        userId: '1',
        syncStatus: SyncStatus.success,
        createdAt: now,
        updatedAt: now,
      ),
      ClientModel(
        id: 'client-004',
        name: 'Mini Market La Victoire',
        code: 'MM004',
        businessType: BusinessType.boutique,
        category: ClientCategory.b,
        visitFrequency: VisitFrequency.biweekly,
        zone: 'Abidjan Nord',
        address: 'Abobo, Abidjan',
        latitude: 5.4167,
        longitude: -4.0208,
        phone: '+225 27 23 45 67 89',
        contactPerson: 'Koffi Aya',
        notes: 'Paiement à 30 jours',
        isActive: true,
        userId: '1',
        syncStatus: SyncStatus.pending,
        createdAt: now,
        updatedAt: now,
      ),
      ClientModel(
        id: 'client-005',
        name: 'Épicerie Chez Kouadio',
        code: 'EP005',
        businessType: BusinessType.boutique,
        category: ClientCategory.c,
        visitFrequency: VisitFrequency.monthly,
        zone: 'Abidjan Ouest',
        address: 'Yopougon, Abidjan',
        latitude: 5.3364,
        longitude: -4.0579,
        phone: '+225 27 24 56 78 90',
        contactPerson: 'Kouadio Jean',
        isActive: true,
        userId: '1',
        syncStatus: SyncStatus.success,
        createdAt: now,
        updatedAt: now,
      ),
      ClientModel(
        id: 'client-006',
        name: 'Boutique Adjamé Express',
        code: 'HL006',
        businessType: BusinessType.distributeur,
        category: ClientCategory.c,
        visitFrequency: VisitFrequency.monthly,
        zone: 'Abidjan Centre',
        address: 'Adjamé, Abidjan',
        latitude: 5.3515,
        longitude: -4.0241,
        phone: '+225 27 25 67 89 01',
        contactPerson: 'N\'Guessan Marie',
        isActive: true,
        userId: '1',
        syncStatus: SyncStatus.success,
        createdAt: now,
        updatedAt: now,
      ),
    ];
  }

  // Mock products
  static List<ProductModel> getMockProducts() {
    final now = DateTime.now();
    return [
      ProductModel(
        id: _uuid.v4(),
        name: 'Eau Minérale Sidi Ali 1.5L',
        code: 'PROD001',
        packaging: 'Pack de 6 bouteilles',
        priceSegment: PriceSegment.budget,
        basePrice: 18.00,
        isActive: true,
        createdAt: now,
      ),
      ProductModel(
        id: _uuid.v4(),
        name: 'Soda Orange 33cl',
        code: 'PROD002',
        packaging: 'Canette',
        priceSegment: PriceSegment.standard,
        basePrice: 5.00,
        isActive: true,
        createdAt: now,
      ),
      ProductModel(
        id: _uuid.v4(),
        name: 'Jus d\'Orange Naturel 1L',
        code: 'PROD003',
        packaging: 'Bouteille',
        priceSegment: PriceSegment.premium,
        basePrice: 15.00,
        isActive: true,
        createdAt: now,
      ),
      ProductModel(
        id: _uuid.v4(),
        name: 'Limonade Citron 1L',
        code: 'PROD004',
        packaging: 'Bouteille en verre',
        priceSegment: PriceSegment.standard,
        basePrice: 8.00,
        isActive: true,
        createdAt: now,
      ),
      ProductModel(
        id: _uuid.v4(),
        name: 'Eau Gazeuse Oulmès 1L',
        code: 'PROD005',
        packaging: 'Bouteille',
        priceSegment: PriceSegment.premium,
        basePrice: 6.00,
        isActive: true,
        createdAt: now,
      ),
      ProductModel(
        id: _uuid.v4(),
        name: 'Soda Cola 1.5L',
        code: 'PROD006',
        packaging: 'Bouteille PET',
        priceSegment: PriceSegment.standard,
        basePrice: 10.00,
        isActive: true,
        createdAt: now,
      ),
      ProductModel(
        id: _uuid.v4(),
        name: 'Thé Glacé Pêche 50cl',
        code: 'PROD007',
        packaging: 'Canette',
        priceSegment: PriceSegment.premium,
        basePrice: 7.00,
        isActive: true,
        createdAt: now,
      ),
      ProductModel(
        id: _uuid.v4(),
        name: 'Eau de Source 5L',
        code: 'PROD008',
        packaging: 'Bidon',
        priceSegment: PriceSegment.budget,
        basePrice: 12.00,
        isActive: true,
        createdAt: now,
      ),
    ];
  }

  // Mock route for today
  static RouteModel getMockRoute(String userId) {
    final now = DateTime.now();
    final clients = getMockClients();

    final route = RouteModel(
      id: _uuid.v4(),
      userId: userId,
      routeDate: now,
      isOptimized: true,
      notes: 'Tournée optimisée - secteur Centre',
      createdAt: now,
      updatedAt: now,
      items: [],
    );

    final items = clients.take(4).toList().asMap().entries.map((entry) {
      return RouteItemModel(
        id: _uuid.v4(),
        routeId: route.id,
        clientId: entry.value.id,
        sequenceOrder: entry.key + 1,
        status: entry.key == 0
            ? VisitStatus.done
            : entry.key == 1
                ? VisitStatus.inProgress
                : VisitStatus.todo,
        startedAt: entry.key == 0
            ? now.subtract(const Duration(hours: 2))
            : entry.key == 1
                ? now.subtract(const Duration(minutes: 15))
                : null,
        completedAt:
            entry.key == 0 ? now.subtract(const Duration(hours: 1, minutes: 30)) : null,
        client: entry.value,
      );
    }).toList();

    return route.copyWith(items: items);
  }

  // Mock alerts
  static List<AlertModel> getMockAlerts(String userId) {
    final now = DateTime.now();
    final clients = getMockClients();

    return [
      AlertModel(
        id: _uuid.v4(),
        clientId: clients[0].id,
        userId: userId,
        alertType: AlertType.ruptureGrave,
        priority: AlertPriority.urgent,
        title: 'Rupture de stock - Eau minérale',
        description: 'Plus de stock d\'eau minérale 1.5L depuis 2 jours',
        latitude: clients[0].latitude,
        longitude: clients[0].longitude,
        status: 'pending',
        syncStatus: SyncStatus.pending,
        createdAt: now.subtract(const Duration(hours: 3)),
      ),
      AlertModel(
        id: _uuid.v4(),
        clientId: clients[1].id,
        userId: userId,
        alertType: AlertType.litige,
        priority: AlertPriority.high,
        title: 'Litige sur facture',
        description: 'Client conteste montant facture du mois dernier',
        latitude: clients[1].latitude,
        longitude: clients[1].longitude,
        status: 'pending',
        syncStatus: SyncStatus.success,
        createdAt: now.subtract(const Duration(days: 1)),
      ),
      AlertModel(
        id: _uuid.v4(),
        clientId: clients[2].id,
        userId: userId,
        alertType: AlertType.concurrence,
        priority: AlertPriority.medium,
        title: 'Nouvelle concurrence',
        description: 'Nouveau fournisseur concurrent proposant -15%',
        latitude: clients[2].latitude,
        longitude: clients[2].longitude,
        status: 'resolved',
        syncStatus: SyncStatus.success,
        createdAt: now.subtract(const Duration(days: 3)),
        resolvedAt: now.subtract(const Duration(days: 1)),
      ),
    ];
  }

  // Generate mock order number
  static String generateOrderNumber() {
    final now = DateTime.now();
    return 'CMD${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}-${now.millisecondsSinceEpoch % 10000}';
  }
}
