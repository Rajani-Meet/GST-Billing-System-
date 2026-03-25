import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../providers/cart_provider.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../widgets/common/gst_badge.dart';

class CartItemTile extends StatelessWidget {
  final CartItem item;
  const CartItemTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<CartProvider>();
    return Dismissible(
      key: Key(item.product.id),
      direction: DismissDirection.endToStart,
      background: Container(
        color: Theme.of(context).colorScheme.error,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 16),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (_) => provider.removeProduct(item.product.id),
      child: ListTile(
        title: Text(item.product.name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${CurrencyFormatter.formatINR(item.product.price)} x ${item.quantity}'),
            Row(
              children: [
                GstBadge(rate: item.product.gstRate),
                const SizedBox(width: 8),
                Text('Tax: ${CurrencyFormatter.formatINR(item.cgstAmount + item.sgstAmount)}'),
              ],
            )
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.remove_circle_outline),
              onPressed: () => provider.updateQuantity(item.product.id, item.quantity - 1),
            ),
            Text('${item.quantity}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            IconButton(
              icon: const Icon(Icons.add_circle_outline),
              onPressed: () => provider.updateQuantity(item.product.id, item.quantity + 1),
            ),
          ],
        ),
      ),
    );
  }
}
