import 'package:flutter/material.dart';
import '../../widgets/app_background.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: const Text('My Orders')),
      body: AppBackground(
        child: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _OrderCard(
            id: '#SNK1023',
            date: 'Dec 28, 2025',
            total: 24.50,
          ),
          _OrderCard(
            id: '#SNK1018',
            date: 'Dec 24, 2025',
            total: 18.00,
          ),
        ],
      ),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final String id;
  final String date;
  final double total;

  const _OrderCard({
    required this.id,
    required this.date,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(Icons.receipt_long_outlined),
        title: Text('Order $id'),
        subtitle: Text(date),
        trailing: Text(
          '\$${total.toStringAsFixed(2)}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
