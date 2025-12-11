import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sira/core/constants/app_constants.dart';
import 'package:sira/core/routes/app_router.dart';
import 'package:sira/core/theme/app_theme.dart';
import 'package:sira/domain/services/mock_data_service.dart';
import 'package:sira/domain/services/sync_service.dart';
import 'package:sira/presentation/providers/auth_provider.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final SyncService _syncService = SyncService();
  SyncStatus _syncStatus = SyncStatus.success;

  @override
  void initState() {
    super.initState();
    _syncService.syncStatusStream.listen((status) {
      if (mounted) {
        setState(() {
          _syncStatus = status;
        });
      }
    });
    _syncService.startAutoSync();
  }

  @override
  void dispose() {
    _syncService.stopAutoSync();
    _syncService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final user = context.watch<AuthProvider>().currentUser;
    final route = MockDataService.getMockRoute(user?.id ?? '1');
    final clients = MockDataService.getMockClients();

    return Scaffold(
      appBar: AppBar(
        title: const Text('SIRA'),
        actions: [
          _buildSyncIndicator(),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => context.push(AppRouter.profile),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await _syncService.syncAll();
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildWelcomeCard(theme, user?.name ?? 'Utilisateur'),
            const SizedBox(height: 16),
            _buildRouteProgressCard(theme, route),
            const SizedBox(height: 16),
            _buildQuickStats(theme, clients.length),
            const SizedBox(height: 24),
            Text(
              'Actions rapides',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildQuickActions(theme),
          ],
        ),
      ),
    );
  }

  Widget _buildSyncIndicator() {
    IconData icon;
    Color? color;

    switch (_syncStatus) {
      case SyncStatus.syncing:
        icon = Icons.sync;
        color = AppTheme.infoColor;
        break;
      case SyncStatus.success:
        icon = Icons.cloud_done;
        color = AppTheme.successColor;
        break;
      case SyncStatus.error:
        icon = Icons.cloud_off;
        color = AppTheme.errorColor;
        break;
      case SyncStatus.pending:
        icon = Icons.cloud_upload;
        color = AppTheme.warningColor;
        break;
    }

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: _syncStatus == SyncStatus.syncing
          ? const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Icon(icon, color: color),
    );
  }

  Widget _buildWelcomeCard(ThemeData theme, String userName) {
    final greeting = _getGreeting();
    final today = DateFormat('EEEE d MMMM yyyy', 'fr_FR').format(DateTime.now());

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$greeting, $userName',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              today,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRouteProgressCard(ThemeData theme, route) {
    return Card(
      child: InkWell(
        onTap: () => context.push(AppRouter.route),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.route,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Tournée du jour',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              LinearProgressIndicator(
                value: route.progress,
                minHeight: 8,
                borderRadius: BorderRadius.circular(4),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${route.completedStops} / ${route.totalStops} visites',
                    style: theme.textTheme.bodyLarge,
                  ),
                  Text(
                    '${(route.progress * 100).toInt()}%',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickStats(ThemeData theme, int totalClients) {
    return Card(
      child: InkWell(
        onTap: () => context.push(AppRouter.clients),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Icon(
                Icons.store,
                size: 48,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$totalClients',
                      style: theme.textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    Text(
                      'Clients actifs',
                      style: theme.textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActions(ThemeData theme) {
    final actions = [
      _QuickAction(
        icon: Icons.route,
        label: 'Ma Tournée',
        color: Colors.blue,
        onTap: () => context.push(AppRouter.route),
      ),
      _QuickAction(
        icon: Icons.store,
        label: 'Clients',
        color: Colors.green,
        onTap: () => context.push(AppRouter.clients),
      ),
      _QuickAction(
        icon: Icons.assignment,
        label: 'Visites',
        color: Colors.orange,
        onTap: () => context.push(AppRouter.visits),
      ),
      _QuickAction(
        icon: Icons.warning,
        label: 'Alertes',
        color: Colors.red,
        onTap: () => context.push(AppRouter.alerts),
      ),
      _QuickAction(
        icon: Icons.shopping_cart,
        label: 'Commandes',
        color: Colors.purple,
        onTap: () => context.push(AppRouter.orders),
      ),
      _QuickAction(
        icon: Icons.map,
        label: 'Carte',
        color: Colors.teal,
        onTap: () => context.push(AppRouter.routeMap),
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1,
      ),
      itemCount: actions.length,
      itemBuilder: (context, index) {
        final action = actions[index];
        return Card(
          child: InkWell(
            onTap: action.onTap,
            borderRadius: BorderRadius.circular(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  action.icon,
                  size: 36,
                  color: action.color,
                ),
                const SizedBox(height: 8),
                Text(
                  action.label,
                  style: theme.textTheme.bodySmall,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Bonjour';
    if (hour < 18) return 'Bon après-midi';
    return 'Bonsoir';
  }
}

class _QuickAction {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });
}
