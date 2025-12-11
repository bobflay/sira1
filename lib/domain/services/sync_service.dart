import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:sira/core/constants/app_constants.dart';

class SyncService {
  final Connectivity _connectivity = Connectivity();
  Timer? _syncTimer;
  bool _isSyncing = false;

  final StreamController<SyncStatus> _syncStatusController =
      StreamController<SyncStatus>.broadcast();

  Stream<SyncStatus> get syncStatusStream => _syncStatusController.stream;

  Future<bool> isOnline() async {
    final result = await _connectivity.checkConnectivity();
    return result != ConnectivityResult.none;
  }

  void startAutoSync() {
    _syncTimer?.cancel();
    _syncTimer = Timer.periodic(AppConstants.syncInterval, (_) {
      syncAll();
    });
  }

  void stopAutoSync() {
    _syncTimer?.cancel();
  }

  Future<void> syncAll() async {
    if (_isSyncing) return;

    final online = await isOnline();
    if (!online) {
      _syncStatusController.add(SyncStatus.error);
      return;
    }

    _isSyncing = true;
    _syncStatusController.add(SyncStatus.syncing);

    try {
      // Mock sync process
      await Future.delayed(const Duration(seconds: 2));

      // In production:
      // - Sync pending clients
      // - Sync pending visits
      // - Sync pending orders
      // - Sync pending alerts
      // - Upload photos
      // - Download updates from server

      _syncStatusController.add(SyncStatus.success);
    } catch (e) {
      _syncStatusController.add(SyncStatus.error);
    } finally {
      _isSyncing = false;
    }
  }

  Future<void> syncEntity(String entityType, String entityId) async {
    final online = await isOnline();
    if (!online) return;

    try {
      // Mock sync for specific entity
      await Future.delayed(const Duration(milliseconds: 500));

      // In production: sync specific entity to server
    } catch (e) {
      print('Error syncing $entityType $entityId: $e');
    }
  }

  void dispose() {
    _syncTimer?.cancel();
    _syncStatusController.close();
  }
}
