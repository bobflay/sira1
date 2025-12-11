import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sira/domain/services/mock_data_service.dart';

class OrderFormScreen extends StatefulWidget {
  final String? clientId;
  final String? visitId;
  final String? orderId;

  const OrderFormScreen({
    super.key,
    this.clientId,
    this.visitId,
    this.orderId,
  });

  @override
  State<OrderFormScreen> createState() => _OrderFormScreenState();
}

class _OrderFormScreenState extends State<OrderFormScreen> {
  final Map<String, int> _orderItems = {};
  final products = MockDataService.getMockProducts();
  bool _isSaving = false;

  double get _total {
    double sum = 0;
    _orderItems.forEach((productId, quantity) {
      final product = products.firstWhere((p) => p.id == productId);
      sum += product.basePrice * quantity;
    });
    return sum;
  }

  int get _totalItems {
    return _orderItems.values.fold(0, (sum, qty) => sum + qty);
  }

  void _updateQuantity(String productId, int delta) {
    setState(() {
      final currentQty = _orderItems[productId] ?? 0;
      final newQty = currentQty + delta;
      
      if (newQty <= 0) {
        _orderItems.remove(productId);
      } else {
        _orderItems[productId] = newQty;
      }
    });
  }

  Future<void> _saveOrder() async {
    if (_orderItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez ajouter au moins un produit')),
      );
      return;
    }

    setState(() {
      _isSaving = true;
    });

    await Future.delayed(const Duration(seconds: 1));

    if (mounted) {
      final orderNumber = MockDataService.generateOrderNumber();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Commande $orderNumber créée avec succès')),
      );
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nouvelle Commande'),
      ),
      body: Column(
        children: [
          if (_orderItems.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(16),
              color: theme.colorScheme.primaryContainer,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '$_totalItems articles',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${_total.toStringAsFixed(2)} DH',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                final quantity = _orderItems[product.id] ?? 0;

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product.name,
                                    style: theme.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    product.packaging,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              '${product.basePrice.toStringAsFixed(2)} DH',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: theme.colorScheme.primary,
                              ),
                            ),
                          ],
                        ),
                        if (quantity > 0) ...[
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              IconButton.filled(
                                onPressed: () => _updateQuantity(product.id, -1),
                                icon: const Icon(Icons.remove),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                child: Text(
                                  '$quantity',
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              IconButton.filled(
                                onPressed: () => _updateQuantity(product.id, 1),
                                icon: const Icon(Icons.add),
                              ),
                              const Spacer(),
                              Text(
                                '${(product.basePrice * quantity).toStringAsFixed(2)} DH',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ] else
                          const SizedBox(height: 8),
                        if (quantity == 0)
                          FilledButton.tonalIcon(
                            onPressed: () => _updateQuantity(product.id, 1),
                            icon: const Icon(Icons.add),
                            label: const Text('Ajouter'),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: _orderItems.isNotEmpty
          ? SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: FilledButton(
                  onPressed: _isSaving ? null : _saveOrder,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: _isSaving
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text(
                            'Enregistrer la commande',
                            style: TextStyle(fontSize: 16),
                          ),
                  ),
                ),
              ),
            )
          : null,
    );
  }
}
