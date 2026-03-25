import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/gst_constants.dart';
import '../../../core/utils/validators.dart';
import '../../../data/models/product.dart';
import '../../../providers/product_provider.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/gst_calculator.dart';

class AddEditProductScreen extends StatefulWidget {
  final String? productId;
  const AddEditProductScreen({super.key, this.productId});

  @override
  State<AddEditProductScreen> createState() => _AddEditProductScreenState();
}

class _AddEditProductScreenState extends State<AddEditProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _skuCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  double _gstRate = 18.0;
  bool _isActive = true;

  @override
  void initState() {
    super.initState();
    if (widget.productId != null) {
      final p = context.read<ProductProvider>().allProducts.firstWhere((p) => p.id == widget.productId, orElse: () => Product());
      if (p.id.isNotEmpty) {
        _nameCtrl.text = p.name;
        _skuCtrl.text = p.sku;
        _priceCtrl.text = p.price.toString();
        _gstRate = p.gstRate;
        _isActive = p.isActive;
      }
    }
    _priceCtrl.addListener(() { setState(() {}); });
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final p = Product()
      ..id = widget.productId ?? ''
      ..name = _nameCtrl.text
      ..sku = _skuCtrl.text
      ..price = double.parse(_priceCtrl.text)
      ..gstRate = _gstRate
      ..category = 'General'
      ..stockQty = -1
      ..isActive = _isActive;

    if (widget.productId == null) {
      context.read<ProductProvider>().addProduct(p);
    } else {
      context.read<ProductProvider>().updateProduct(p);
    }
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final price = double.tryParse(_priceCtrl.text) ?? 0;
    final total = GstCalculator.totalPrice(price, _gstRate);
    final cgst = GstCalculator.cgst(price, _gstRate);

    return Scaffold(
      appBar: AppBar(title: Text(widget.productId == null ? 'Add Product' : 'Edit Product')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: 'Name', hintText: 'Product Name', prefixIcon: Icon(Icons.inventory)),
              validator: Validators.validateName,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _skuCtrl,
              decoration: const InputDecoration(labelText: 'SKU', hintText: 'Stock Keeping Unit', prefixIcon: Icon(Icons.qr_code)),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _priceCtrl,
              decoration: const InputDecoration(labelText: 'Base Price (excl. GST)', hintText: '0.00', prefixIcon: Icon(Icons.currency_rupee)),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              validator: Validators.validatePrice,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<double>(
              value: _gstRate,
              decoration: const InputDecoration(labelText: 'GST Rate', prefixIcon: Icon(Icons.percent)),
              items: GstConstants.slabs.map((r) => DropdownMenuItem(value: r, child: Text('$r%'))).toList(),
              onChanged: (v) => setState(() => _gstRate = v!),
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Active'),
              value: _isActive,
              onChanged: (v) => setState(() => _isActive = v),
            ),
            const SizedBox(height: 16),
            Card(
              color: Theme.of(context).colorScheme.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Price Preview', style: Theme.of(context).textTheme.titleLarge),
                    const Divider(),
                    Text('Base: ${CurrencyFormatter.formatINR(price)}'),
                    Text('CGST: ${CurrencyFormatter.formatINR(cgst)}'),
                    Text('SGST: ${CurrencyFormatter.formatINR(cgst)}'),
                    Text('Total: ${CurrencyFormatter.formatINR(total)}', style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.save),
              label: const Text('Save Product'),
            )
          ],
        ),
      ),
    );
  }
}
