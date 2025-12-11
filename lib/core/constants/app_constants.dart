class AppConstants {
  static const String appName = 'SIRA';
  static const String appVersion = '1.0.0';

  // Database
  static const String databaseName = 'sira_db';
  static const int databaseVersion = 1;

  // Sync
  static const Duration syncInterval = Duration(minutes: 15);
  static const int maxRetryAttempts = 3;

  // Photos
  static const int maxPhotoSize = 5 * 1024 * 1024; // 5MB
  static const int imageQuality = 85;

  // GPS
  static const double gpsAccuracyThreshold = 50.0; // meters
  static const Duration gpsTimeout = Duration(seconds: 30);

  // Routing
  static const double routeOptimizationRadius = 50.0; // km

  // Admin password for routing modification
  static const String adminPasswordKey = 'admin_pass_routing';
}

enum UserRole {
  commercialTerrain('Commercial Terrain'),
  responsableBase('Responsable Base Commerciale'),
  directionCommerciale('Direction Commerciale'),
  directionFinanciere('Direction Financière');

  final String displayName;
  const UserRole(this.displayName);
}

enum BusinessType {
  boutique('Boutique'),
  supermarche('Supermarché'),
  demiGrossiste('Demi-Grossiste'),
  distributeur('Distributeur');

  final String label;
  const BusinessType(this.label);
}

enum ClientCategory {
  a('A', 'High Potential'),
  b('B', 'Medium Potential'),
  c('C', 'Low Potential');

  final String code;
  final String description;
  const ClientCategory(this.code, this.description);
}

enum VisitFrequency {
  daily('Quotidien', 1),
  weekly('Hebdomadaire', 7),
  biweekly('Bi-mensuel', 14),
  monthly('Mensuel', 30);

  final String label;
  final int days;
  const VisitFrequency(this.label, this.days);
}

enum VisitStatus {
  todo('À Faire'),
  inProgress('En Cours'),
  done('Terminé'),
  cancelled('Annulé');

  final String label;
  const VisitStatus(this.label);
}

enum AlertType {
  ruptureGrave('Rupture Grave'),
  litige('Litige'),
  concurrence('Activité Concurrent'),
  paiement('Problème Paiement'),
  qualite('Problème Qualité'),
  autre('Autre');

  final String label;
  const AlertType(this.label);
}

enum AlertPriority {
  low('Basse'),
  medium('Moyenne'),
  high('Haute'),
  urgent('Urgente');

  final String label;
  const AlertPriority(this.label);
}

enum SyncStatus {
  pending('En attente'),
  syncing('Synchronisation...'),
  success('Synchronisé'),
  error('Erreur');

  final String label;
  const SyncStatus(this.label);
}

enum PhotoType {
  facade('Façade'),
  shelf('Rayon'),
  product('Produit'),
  document('Document'),
  alert('Alerte'),
  other('Autre');

  final String label;
  const PhotoType(this.label);
}

enum OrderStatus {
  draft('Brouillon'),
  submitted('Envoyé'),
  validated('Validé'),
  rejected('Rejeté'),
  cancelled('Annulé');

  final String label;
  const OrderStatus(this.label);
}

enum PriceSegment {
  budget('Économique'),
  standard('Standard'),
  premium('Premium');

  final String label;
  const PriceSegment(this.label);
}
