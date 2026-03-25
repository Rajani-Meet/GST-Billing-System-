import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../data/models/product.dart';
import '../../../../providers/product_provider.dart';
import '../../../widgets/common/gst_badge.dart';
import '../../../widgets/common/confirmation_dialog.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(product.name, maxLines: 2, overflow: TextOverflow.ellipsis),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('SKU: ${product.sku}'),
            const SizedBox(height: 4),
            Row(
              children: [
                Text(CurrencyFormatter.formatINR(product.price), 
                  style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(width: 8),
                GstBadge(rate: product.gstRate),
              ],
            )
          ],
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            if (value == 'edit') {
              context.push(AppRoutes.editProduct.replaceAll(':id', product.id));
            } else if (value == 'delete') {
              showDialog(
                context: context,
                builder: (ctx) => ConfirmationDialog(
                  title: 'Delete Product',
                  content: 'Are you sure you want to delete ${product.name}?',
                  confirmText: 'Delete',
                  onConfirm: () {
                    context.read<ProductProvider>().deleteProduct(product.id);
                  },
                ),
              );
            }
          },
          itemBuilder: (ctx) => [
            const PopupMenuItem(value: 'edit', child: Text('Edit')),
            const PopupMenuItem(value: 'delete', child: Text('Delete')),
          ],
        ),
      ),
    );
  }
}
