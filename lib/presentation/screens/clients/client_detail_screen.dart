import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sira/core/constants/app_constants.dart';
import 'package:sira/core/routes/app_router.dart';
import 'package:sira/data/models/client_model.dart';
import 'package:sira/domain/services/mock_data_service.dart';
import 'package:sira/presentation/providers/auth_provider.dart';
import 'package:url_launcher/url_launcher.dart';

class ClientDetailScreen extends StatelessWidget {
  final String clientId;

  const ClientDetailScreen({super.key, required this.clientId});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final user = context.watch<AuthProvider>().currentUser;
    final client = MockDataService.getMockClients().firstWhere(
      (c) => c.id == clientId,
      orElse: () => MockDataService.getMockClients().first,
    );

    // Check if user can edit this client
    final canEdit = user?.role == UserRole.commercialTerrain &&
                    user?.zone == client.zone;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Détails Client'),
        actions: [
          if (canEdit)
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () => context.push('${AppRouter.clientForm}?id=$clientId'),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildInfoCard(theme, client),
          const SizedBox(height: 16),
          _buildContactCard(theme, client),
          const SizedBox(height: 16),
          _buildLocationCard(theme, client),
          const SizedBox(height: 16),
          _buildActionsCard(theme, client, context),
          const SizedBox(height: 16),
          if (client.notes != null) _buildNotesCard(theme, client),
        ],
      ),
    );
  }

  Widget _buildInfoCard(ThemeData theme, ClientModel client) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: _getCategoryColor(client.category),
                  child: Text(
                    client.category.code,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        client.name,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (client.code != null)
                        Text(
                          'Code: ${client.code}',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 32),
            _buildInfoRow(
              theme,
              Icons.store,
              'Type de commerce',
              client.businessType.label,
            ),
            const SizedBox(height: 12),
            _buildInfoRow(
              theme,
              Icons.category,
              'Catégorie',
              '${client.category.code} - ${client.category.description}',
            ),
            const SizedBox(height: 12),
            _buildInfoRow(
              theme,
              Icons.calendar_today,
              'Fréquence de visite',
              client.visitFrequency.label,
            ),
            const SizedBox(height: 12),
            _buildInfoRow(
              theme,
              Icons.check_circle,
              'Statut',
              client.isActive ? 'Actif' : 'Inactif',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactCard(ThemeData theme, ClientModel client) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Contact',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            if (client.contactPerson != null)
              _buildInfoRow(
                theme,
                Icons.person,
                'Personne de contact',
                client.contactPerson!,
              ),
            if (client.contactPerson != null) const SizedBox(height: 12),
            if (client.phone != null)
              InkWell(
                onTap: () => _makePhoneCall(client.phone!),
                child: _buildInfoRow(
                  theme,
                  Icons.phone,
                  'Téléphone',
                  client.phone!,
                  showAction: true,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationCard(ThemeData theme, ClientModel client) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Localisation',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildInfoRow(
              theme,
              Icons.location_on,
              'Adresse',
              client.address,
            ),
            const SizedBox(height: 12),
            _buildInfoRow(
              theme,
              Icons.gps_fixed,
              'Coordonnées GPS',
              '${client.latitude.toStringAsFixed(4)}, ${client.longitude.toStringAsFixed(4)}',
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () => _openMaps(client.latitude, client.longitude),
              icon: const Icon(Icons.map),
              label: const Text('Ouvrir dans Maps'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionsCard(ThemeData theme, ClientModel client, BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Actions rapides',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => context.push(
                      '${AppRouter.visitForm}?clientId=${client.id}',
                    ),
                    icon: const Icon(Icons.assignment),
                    label: const Text('Visite'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => context.push(
                      '${AppRouter.orderForm}?clientId=${client.id}',
                    ),
                    icon: const Icon(Icons.shopping_cart),
                    label: const Text('Commande'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => context.push(
                  '${AppRouter.alertForm}?clientId=${client.id}',
                ),
                icon: const Icon(Icons.warning),
                label: const Text('Créer une alerte'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotesCard(ThemeData theme, ClientModel client) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Notes',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              client.notes!,
              style: theme.textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(
    ThemeData theme,
    IconData icon,
    String label,
    String value, {
    bool showAction = false,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          size: 20,
          color: theme.colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              Text(
                value,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        if (showAction)
          Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: theme.colorScheme.onSurfaceVariant,
          ),
      ],
    );
  }

  Color _getCategoryColor(category) {
    switch (category.code) {
      case 'A':
        return Colors.green;
      case 'B':
        return Colors.orange;
      case 'C':
        return Colors.grey;
      default:
        return Colors.blue;
    }
  }

  void _makePhoneCall(String phone) async {
    final uri = Uri(scheme: 'tel', path: phone);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  void _openMaps(double lat, double lng) async {
    final uri = Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lng');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}
