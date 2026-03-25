import os
screens = [
    "dashboard/dashboard_screen",
    "billing/billing_screen",
    "products/products_screen",
    "products/add_edit_product_screen",
    "invoice/invoice_preview_screen",
    "history/history_screen",
    "reports/reports_screen",
    "settings/settings_screen"
]

base = r"c:\Users\Administrator\Desktop\D24IT142\tata_gst_billing\lib\presentation\screens"

for s in screens:
    path = os.path.join(base, f"{s}.dart")
    name = "".join([word.capitalize() for word in s.split("/")[-1].replace("_screen", "").split("_")]) + "Screen"
    content = f"import 'package:flutter/material.dart';\n\nclass {name} extends StatelessWidget {{\n  const {name}({{super.key}});\n\n  @override\n  Widget build(BuildContext context) {{\n    return const Scaffold(body: Center(child: Text('{name}')));\n  }}\n}}\n"
    
    if "AddEdit" in name:
        content = f"import 'package:flutter/material.dart';\n\nclass AddEditProductScreen extends StatelessWidget {{\n  final String? productId;\n  const AddEditProductScreen({{super.key, this.productId}});\n\n  @override\n  Widget build(BuildContext context) {{\n    return Scaffold(body: Center(child: Text('AddEditProductScreen')));\n  }}\n}}\n"
    if "InvoicePreview" in name:
        content = f"import 'package:flutter/material.dart';\n\nclass InvoicePreviewScreen extends StatelessWidget {{\n  final String invoiceId;\n  const InvoicePreviewScreen({{super.key, required this.invoiceId}});\n\n  @override\n  Widget build(BuildContext context) {{\n    return Scaffold(body: Center(child: Text('InvoicePreviewScreen $invoiceId')));\n  }}\n}}\n"

    with open(path, "w") as f:
        f.write(content)
