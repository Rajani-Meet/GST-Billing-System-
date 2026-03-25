class GstCalculator {
  static double cgst(double basePrice, double gstRate) {
    if (basePrice <= 0) return 0;
    return (basePrice * gstRate) / 200;
  }

  static double sgst(double basePrice, double gstRate) {
    if (basePrice <= 0) return 0;
    return (basePrice * gstRate) / 200;
  }

  static double totalTax(double basePrice, double gstRate) {
    return cgst(basePrice, gstRate) + sgst(basePrice, gstRate);
  }

  static double totalPrice(double basePrice, double gstRate) {
    if (basePrice <= 0) return 0;
    return basePrice + totalTax(basePrice, gstRate);
  }

  static double lineTotal(double basePrice, int qty, double gstRate) {
    if (basePrice <= 0 || qty <= 0) return 0;
    return totalPrice(basePrice, gstRate) * qty;
  }

  static double lineCgst(double basePrice, int qty, double gstRate) {
    if (basePrice <= 0 || qty <= 0) return 0;
    return cgst(basePrice, gstRate) * qty;
  }

  static double lineSgst(double basePrice, int qty, double gstRate) {
    if (basePrice <= 0 || qty <= 0) return 0;
    return sgst(basePrice, gstRate) * qty;
  }
}
