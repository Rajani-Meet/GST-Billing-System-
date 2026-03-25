class AppSettings {
  final String companyName;
  final String gstin;
  final String address;
  final String invoicePrefix;
  final double defaultGstRate;
  final String themeMode;

  AppSettings({
    this.companyName = 'TATA Retail Solutions',
    this.gstin = '',
    this.address = '',
    this.invoicePrefix = 'INV',
    this.defaultGstRate = 18.0,
    this.themeMode = 'system',
  });
}
