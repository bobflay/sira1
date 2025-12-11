import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sira/core/routes/app_router.dart';

class OrdersListScreen extends StatelessWidget {
  const OrdersListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Commandes'),
      ),
      body: const Center(
        child: Text('Liste des commandes - À implémenter'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(AppRouter.orderForm),
        icon: const Icon(Icons.add_shopping_cart),
        label: const Text('Nouvelle commande'),
      ),
    );
  }
}
