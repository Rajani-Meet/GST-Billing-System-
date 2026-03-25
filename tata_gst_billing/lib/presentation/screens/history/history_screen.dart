import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/invoice_provider.dart';
import '../../widgets/common/app_drawer.dart';
import '../../widgets/common/empty_state_widget.dart';
import 'widgets/invoice_list_tile.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final invoices = context.watch<InvoiceProvider>().searchInvoices(_searchQuery);

    return Scaffold(
      appBar: AppBar(title: const Text('Transaction History')),
      drawer: const AppDrawer(),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: (q) => setState(() => _searchQuery = q),
              decoration: const InputDecoration(
                labelText: 'Search Invoices',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Expanded(
            child: invoices.isEmpty
              ? const EmptyStateWidget(
                  icon: Icons.receipt_long,
                  title: 'No Invoices',
                  subtitle: 'No transaction history found',
                )
              : ListView.builder(
                  itemCount: invoices.length,
                  itemBuilder: (ctx, i) => InvoiceListTile(invoice: invoices[i]),
                ),
          ),
        ],
      ),
    );
  }
}
