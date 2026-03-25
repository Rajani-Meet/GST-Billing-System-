import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../data/models/invoice.dart';
import '../../../../providers/invoice_provider.dart';
import '../../../widgets/common/confirmation_dialog.dart';

class InvoiceListTile extends StatelessWidget {
  final Invoice invoice;
  const InvoiceListTile({super.key, required this.invoice});

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(invoice.id),
      direction: DismissDirection.endToStart,
      background: Container(
        color: Theme.of(context).colorScheme.error,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 16),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      confirmDismiss: (_) async {
        bool confirm = false;
        await showDialog(
          context: context,
          builder: (ctx) => ConfirmationDialog(
            title: 'Delete Invoice',
            content: 'Are you sure you want to delete invoice ${invoice.invoiceNumber}?',
            confirmText: 'Delete',
            onConfirm: () => confirm = true,
          ),
        );
        return confirm;
      },
      onDismissed: (_) {
        context.read<InvoiceProvider>().deleteInvoice(invoice.id);
      },
      child: ListTile(
        onTap: () => context.push(AppRoutes.invoice.replaceAll(':id', invoice.id)),
        leading: CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          child: Icon(Icons.receipt, color: Theme.of(context).colorScheme.primary),
        ),
        title: Text(invoice.invoiceNumber, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('${invoice.customerName} • ${invoice.createdAt.toString().split(' ')[0]}'),
        trailing: Text(CurrencyFormatter.formatINR(invoice.grandTotal), 
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
      ),
    );
  }
}
