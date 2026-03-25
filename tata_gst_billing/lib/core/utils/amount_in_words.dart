class AmountInWords {
  static String convert(double amount) {
    if (amount == 0) return "Zero Only";

    int number = amount.floor();
    int paise = ((amount - number) * 100).round();

    String convertToWords(int n) {
      if (n == 0) return "";
      
      const units = ["", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"];
      const tens = ["", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"];

      if (n < 20) return units[n];
      if (n < 100) return "${tens[n ~/ 10]} ${units[n % 10]}".trim();
      if (n < 1000) return "${units[n ~/ 100]} Hundred ${convertToWords(n % 100)}".trim();
      if (n < 100000) return "${convertToWords(n ~/ 1000)} Thousand ${convertToWords(n % 1000)}".trim();
      if (n < 10000000) return "${convertToWords(n ~/ 100000)} Lakh ${convertToWords(n % 100000)}".trim();
      return "${convertToWords(n ~/ 10000000)} Crore ${convertToWords(n % 10000000)}".trim();
    }

    String result = "Rupees ${convertToWords(number)}";
    if (paise > 0) {
      result += " and ${convertToWords(paise)} Paise";
    }
    return "$result Only";
  }
}
