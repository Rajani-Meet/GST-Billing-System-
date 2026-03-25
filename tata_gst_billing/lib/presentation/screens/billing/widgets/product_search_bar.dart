import 'package:flutter/material.dart';

class ProductSearchBar extends StatefulWidget {
  final Function(String) onSearch;
  const ProductSearchBar({super.key, required this.onSearch});

  @override
  State<ProductSearchBar> createState() => _ProductSearchBarState();
}

class _ProductSearchBarState extends State<ProductSearchBar> {
  final _ctrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: _ctrl,
        onChanged: widget.onSearch,
        decoration: InputDecoration(
          labelText: 'Search Products',
          hintText: 'Search by name or SKU...',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              _ctrl.clear();
              widget.onSearch('');
            },
          )
        ),
      ),
    );
  }
}
