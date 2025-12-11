import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sira/core/constants/app_constants.dart';
import 'package:sira/core/routes/app_router.dart';
import 'package:sira/core/theme/app_theme.dart';
import 'package:sira/data/models/client_model.dart';
import 'package:sira/domain/services/mock_data_service.dart';
import 'package:sira/presentation/providers/auth_provider.dart';

class ClientsListScreen extends StatefulWidget {
  const ClientsListScreen({super.key});

  @override
  State<ClientsListScreen> createState() => _ClientsListScreenState();
}

class _ClientsListScreenState extends State<ClientsListScreen> {
  final List<ClientModel> _clients = MockDataService.getMockClients();
  List<ClientModel> _filteredClients = [];
  String _searchQuery = '';
  ClientCategory? _filterCategory;

  @override
  void initState() {
    super.initState();
    _filteredClients = _clients;
  }

  void _filterClients() {
    setState(() {
      _filteredClients = _clients.where((client) {
        final matchesSearch = client.name
                .toLowerCase()
                .contains(_searchQuery.toLowerCase()) ||
            (client.code?.toLowerCase().contains(_searchQuery.toLowerCase()) ??
                false);
        final matchesCategory =
            _filterCategory == null || client.category == _filterCategory;
        return matchesSearch && matchesCategory;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final user = context.watch<AuthProvider>().currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Clients'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterDialog,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Rechercher un client...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          setState(() {
                            _searchQuery = '';
                          });
                          _filterClients();
                        },
                      )
                    : null,
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
                _filterClients();
              },
            ),
          ),
          if (_filterCategory != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Chip(
                label: Text('Catégorie ${_filterCategory!.code}'),
                onDeleted: () {
                  setState(() {
                    _filterCategory = null;
                  });
                  _filterClients();
                },
              ),
            ),
          Expanded(
            child: _filteredClients.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.store_outlined,
                          size: 64,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Aucun client trouvé',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(
                      left: 16,
                      right: 16,
                      top: 16,
                      bottom: 88, // Extra space for FAB
                    ),
                    itemCount: _filteredClients.length,
                    itemBuilder: (context, index) {
                      final client = _filteredClients[index];
                      return _buildClientCard(theme, client);
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: user?.role == UserRole.commercialTerrain
          ? FloatingActionButton.extended(
              onPressed: () => context.push(AppRouter.clientForm),
              icon: const Icon(Icons.add),
              label: const Text('Nouveau client'),
            )
          : null,
    );
  }

  Widget _buildClientCard(ThemeData theme, ClientModel client) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => context.push('${AppRouter.clients}/${client.id}'),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: _getCategoryColor(client.category),
                    child: Text(
                      client.category.code,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          client.name,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (client.code != null)
                          Text(
                            client.code!,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                      ],
                    ),
                  ),
                  _buildSyncStatusBadge(client.syncStatus),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 16,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      client.address,
                      style: theme.textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildInfoChip(
                    theme,
                    Icons.store,
                    client.businessType.label,
                  ),
                  _buildInfoChip(
                    theme,
                    Icons.calendar_today,
                    client.visitFrequency.label,
                  ),
                  if (client.phone != null)
                    _buildInfoChip(
                      theme,
                      Icons.phone,
                      client.phone!,
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoChip(ThemeData theme, IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceVariant,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14),
          const SizedBox(width: 4),
          Text(
            label,
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  Widget _buildSyncStatusBadge(SyncStatus status) {
    IconData icon;
    Color color;

    switch (status) {
      case SyncStatus.success:
        icon = Icons.cloud_done;
        color = AppTheme.successColor;
        break;
      case SyncStatus.pending:
        icon = Icons.cloud_upload;
        color = AppTheme.warningColor;
        break;
      case SyncStatus.syncing:
        icon = Icons.sync;
        color = AppTheme.infoColor;
        break;
      case SyncStatus.error:
        icon = Icons.cloud_off;
        color = AppTheme.errorColor;
        break;
    }

    return Icon(icon, size: 20, color: color);
  }

  Color _getCategoryColor(ClientCategory category) {
    switch (category) {
      case ClientCategory.a:
        return Colors.green;
      case ClientCategory.b:
        return Colors.orange;
      case ClientCategory.c:
        return Colors.grey;
    }
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filtrer par catégorie'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<ClientCategory?>(
              title: const Text('Toutes'),
              value: null,
              groupValue: _filterCategory,
              onChanged: (value) {
                setState(() {
                  _filterCategory = value;
                });
                _filterClients();
                Navigator.pop(context);
              },
            ),
            ...ClientCategory.values.map((category) {
              return RadioListTile<ClientCategory?>(
                title: Text('Catégorie ${category.code} - ${category.description}'),
                value: category,
                groupValue: _filterCategory,
                onChanged: (value) {
                  setState(() {
                    _filterCategory = value;
                  });
                  _filterClients();
                  Navigator.pop(context);
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}
