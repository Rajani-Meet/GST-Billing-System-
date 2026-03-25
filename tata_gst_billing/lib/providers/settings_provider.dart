import 'package:flutter/material.dart';
import '../../services/hive_service.dart';
import '../data/models/app_settings.dart';

class SettingsProvider extends ChangeNotifier {
  AppSettings _settings = AppSettings();
  AppSettings get settings => _settings;

  void load() {
    final box = HiveService.settings;
    final companyName = box.get('companyName', defaultValue: 'TATA Retail Solutions');
    final gstin = box.get('gstin', defaultValue: '');
    final address = box.get('address', defaultValue: '');
    final invoicePrefix = box.get('invoicePrefix', defaultValue: 'INV');
    final defaultGstRate = box.get('defaultGstRate', defaultValue: 18.0);
    final themeMode = box.get('themeMode', defaultValue: 'system');
    
    _settings = AppSettings(
      companyName: companyName,
      gstin: gstin,
      address: address,
      invoicePrefix: invoicePrefix,
      defaultGstRate: defaultGstRate,
      themeMode: themeMode,
    );
    notifyListeners();
  }

  Future<void> updateSettings(AppSettings newSettings) async {
    final box = HiveService.settings;
    await box.put('companyName', newSettings.companyName);
    await box.put('gstin', newSettings.gstin);
    await box.put('address', newSettings.address);
    await box.put('invoicePrefix', newSettings.invoicePrefix);
    await box.put('defaultGstRate', newSettings.defaultGstRate);
    await box.put('themeMode', newSettings.themeMode);
    _settings = newSettings;
    notifyListeners();
  }

  ThemeMode getThemeMode() {
    switch (_settings.themeMode) {
      case 'light': return ThemeMode.light;
      case 'dark': return ThemeMode.dark;
      default: return ThemeMode.system;
    }
  }
}
