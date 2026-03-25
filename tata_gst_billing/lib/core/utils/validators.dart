class Validators {
  static String? validatePrice(String? value) {
    if (value == null || value.isEmpty) return 'Price is required';
    if (double.tryParse(value) == null) return 'Enter a valid price';
    if (double.parse(value) < 0) return 'Price cannot be negative';
    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.isEmpty) return 'Name is required';
    if (value.length < 3) return 'Name must be at least 3 characters';
    return null;
  }

  static String? validateGSTIN(String? value) {
    if (value == null || value.isEmpty) return null; // Optional
    if (value.length != 15) return 'GSTIN must be 15 characters';
    final regExp = RegExp(r'^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}$');
    if (!regExp.hasMatch(value.toUpperCase())) return 'Invalid GSTIN format';
    return null;
  }
}
