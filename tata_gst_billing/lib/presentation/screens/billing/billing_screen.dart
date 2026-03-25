import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/router/app_router.dart';
import '../../../providers/product_provider.dart';
import '../../../providers/cart_provider.dart';
import '../../widgets/common/app_drawer.dart';
import '../../widgets/common/confirmation_dialog.dart';
import 'widgets/product_search_bar.dart';
import 'widgets/product_quick_grid.dart';
import 'widgets/cart_item_tile.dart';
import 'widgets/bill_summary_panel.dart';

class BillingScreen extends StatefulWidget {
  const BillingScreen({super.key});

  @override
  State<BillingScreen> createState() => _BillingScreenState();
}

class _BillingScreenState extends State<BillingScreen> {
  String _searchQuery = '';

  void _showCustomerBottomSheet() {
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(ctx).viewInsets.bottom,
          left: 16, right: 16, top: 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Customer Details', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Customer Name', prefixIcon: Icon(Icons.person)),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: phoneCtrl,
              decoration: const InputDecoration(labelText: 'Phone Number', prefixIcon: Icon(Icons.phone)),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () async {
                final invoice = await context.read<CartProvider>().checkout(
                  customerName: nameCtrl.text.isEmpty ? 'Cash Customer' : nameCtrl.text,
                  customerPhone: phoneCtrl.text,
                  discount: 0,
                  discountType: 'flat',
                  paymentMethod: 'cash',
                );
                if (ctx.mounted) {
                  Navigator.pop(ctx);
                  context.push(AppRoutes.invoice.replaceAll(':id', invoice.id));
                }
              },
              child: const Text('Complete Checkout'),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width >= 600;
    final products = context.watch<ProductProvider>().searchProducts(_searchQuery);
    final cartItems = context.watch<CartProvider>().items;

    final catalogWidget = Column(
      children: [
        ProductSearchBar(onSearch: (q) => setState(() => _searchQuery = q)),
        Expanded(child: ProductQuickGrid(products: products.where((p) => p.isActive).toList())),
      ],
    );

    final cartWidget = Column(
      children: [
        if (cartItems.isEmpty)
          const Expanded(child: Center(child: Text('Cart is empty'))),
        if (cartItems.isNotEmpty)
          Expanded(
            child: ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (ctx, i) => CartItemTile(item: cartItems[i]),
            ),
          ),
        BillSummaryPanel(onGenerateInvoice: _showCustomerBottomSheet),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Billing'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: () {
              if (cartItems.isEmpty) return;
              showDialog(
                context: context,
                builder: (ctx) => ConfirmationDialog(
                  title: 'Clear Cart',
                  content: 'Are you sure you want to clear all items?',
                  confirmText: 'Clear',
                  onConfirm: () => context.read<CartProvider>().clearCart(),
                ),
              );
            },
          )
        ],
      ),
      drawer: const AppDrawer(),
      body: isTablet
          ? Row(
              children: [
                Expanded(flex: 3, child: catalogWidget),
                const VerticalDivider(width: 1),
                Expanded(flex: 2, child: Container(
                  color: Theme.of(context).colorScheme.surface,
                  child: cartWidget,
                )),
              ],
            )
          : DefaultTabController(
              length: 2,
              child: Column(
                children: [
                  const TabBar(
                    tabs: [Tab(text: 'Catalog'), Tab(text: 'Cart')],
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [catalogWidget, cartWidget],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
