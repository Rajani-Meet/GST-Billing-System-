import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../data/models/product.dart';
import '../../../../providers/cart_provider.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../widgets/common/gst_badge.dart';

class ProductQuickGrid extends StatelessWidget {
  final List<Product> products;
  const ProductQuickGrid({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) {
      return const Center(child: Text('No products found for billing'));
    }
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.85,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final p = products[index];
        return Card(
          child: InkWell(
            onTap: () => context.read<CartProvider>().addProduct(p),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(p.name, maxLines: 2, overflow: TextOverflow.ellipsis, 
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(p.sku, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                  const Spacer(),
                  Text(CurrencyFormatter.formatINR(p.price)),
                  GstBadge(rate: p.gstRate),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () => context.read<CartProvider>().addProduct(p),
                      child: const Text('Add'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
