import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/invoice_provider.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../widgets/common/app_drawer.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final taxByRate = context.watch<InvoiceProvider>().taxByGstRate;
    
    return Scaffold(
      appBar: AppBar(title: const Text('Tax Reports')),
      drawer: const AppDrawer(),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('GST Collected Summary', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          if (taxByRate.isEmpty)
            const Center(child: Text('No tax data available.')),
          for (final entry in taxByRate.entries)
            Card(
              child: ListTile(
                title: Text('GST @ ${entry.key}%'),
                trailing: Text(CurrencyFormatter.formatINR(entry.value), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
        ],
      ),
    );
  }
}
