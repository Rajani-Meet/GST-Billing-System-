import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/settings_provider.dart';
import '../../../data/models/app_settings.dart';
import '../../widgets/common/app_drawer.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameCtrl;
  late TextEditingController _gstinCtrl;
  late TextEditingController _addressCtrl;
  late TextEditingController _prefixCtrl;
  late String _themeMode;

  @override
  void initState() {
    super.initState();
    final s = context.read<SettingsProvider>().settings;
    _nameCtrl = TextEditingController(text: s.companyName);
    _gstinCtrl = TextEditingController(text: s.gstin);
    _addressCtrl = TextEditingController(text: s.address);
    _prefixCtrl = TextEditingController(text: s.invoicePrefix);
    _themeMode = s.themeMode;
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      final newSettings = AppSettings(
        companyName: _nameCtrl.text,
        gstin: _gstinCtrl.text,
        address: _addressCtrl.text,
        invoicePrefix: _prefixCtrl.text,
        themeMode: _themeMode,
        defaultGstRate: 18.0,
      );
      context.read<SettingsProvider>().updateSettings(newSettings);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Settings saved successfully')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      drawer: const AppDrawer(),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Company Details', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: 'Company Name'),
              validator: (v) => v!.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _gstinCtrl,
              decoration: const InputDecoration(labelText: 'GSTIN'),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _addressCtrl,
              decoration: const InputDecoration(labelText: 'Address'),
              maxLines: 3,
            ),
            const Divider(height: 32),
            Text('Invoice Configuration', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            TextFormField(
              controller: _prefixCtrl,
              decoration: const InputDecoration(labelText: 'Invoice Number Prefix', hintText: 'INV'),
            ),
            const Divider(height: 32),
            Text('App Preferences', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _themeMode,
              decoration: const InputDecoration(labelText: 'Theme Mode'),
              items: const [
                DropdownMenuItem(value: 'system', child: Text('System Default')),
                DropdownMenuItem(value: 'light', child: Text('Light Theme')),
                DropdownMenuItem(value: 'dark', child: Text('Dark Theme')),
              ],
              onChanged: (v) => setState(() => _themeMode = v!),
            ),
            const SizedBox(height: 32),
            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.save),
              label: const Text('Save Settings'),
            )
          ],
        ),
      ),
    );
  }
}
