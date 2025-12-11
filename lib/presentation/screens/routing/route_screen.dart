import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sira/core/constants/app_constants.dart';
import 'package:sira/core/routes/app_router.dart';
import 'package:sira/core/theme/app_theme.dart';
import 'package:sira/domain/services/mock_data_service.dart';
import 'package:sira/presentation/providers/auth_provider.dart';

class RouteScreen extends StatelessWidget {
  const RouteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final user = context.watch<AuthProvider>().currentUser;
    final route = MockDataService.getMockRoute(user?.id ?? '1');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ma Tournée'),
        actions: [
          IconButton(
            icon: const Icon(Icons.map),
            onPressed: () => context.push(AppRouter.routeMap),
          ),
        ],
      ),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Progression',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${route.completedStops} / ${route.totalStops}',
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: route.progress,
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: route.items.length,
              itemBuilder: (context, index) {
                final item = route.items[index];
                final client = item.client!;
                
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: _getStatusColor(item.status),
                      child: Text(
                        '${index + 1}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(
                      client.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(client.address),
                        const SizedBox(height: 4),
                        Chip(
                          label: Text(
                            item.status.label,
                            style: const TextStyle(fontSize: 12),
                          ),
                          backgroundColor: _getStatusColor(item.status).withOpacity(0.2),
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
                    trailing: item.status == VisitStatus.todo
                        ? IconButton(
                            icon: const Icon(Icons.play_arrow),
                            onPressed: () => context.push(
                              '${AppRouter.visitForm}?clientId=${client.id}&routeItemId=${item.id}',
                            ),
                          )
                        : item.status == VisitStatus.done
                            ? const Icon(Icons.check_circle, color: AppTheme.successColor)
                            : const Icon(Icons.pending, color: AppTheme.infoColor),
                    isThreeLine: true,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(VisitStatus status) {
    switch (status) {
      case VisitStatus.todo:
        return AppTheme.todoColor;
      case VisitStatus.inProgress:
        return AppTheme.inProgressColor;
      case VisitStatus.done:
        return AppTheme.doneColor;
      case VisitStatus.cancelled:
        return AppTheme.errorColor;
    }
  }
}
