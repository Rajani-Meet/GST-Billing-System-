import 'package:flutter_test/flutter_test.dart';
import 'package:tata_gst_billing/core/utils/gst_calculator.dart';

void main() {
  group('GstCalculator Tests', () {
    test('5% slab: 1000 base → cgst=25, sgst=25, total=1050', () {
      expect(GstCalculator.cgst(1000, 5.0), 25.0);
      expect(GstCalculator.sgst(1000, 5.0), 25.0);
      expect(GstCalculator.totalPrice(1000, 5.0), 1050.0);
    });

    test('12% slab: 1000 base → cgst=60, sgst=60, total=1120', () {
      expect(GstCalculator.cgst(1000, 12.0), 60.0);
      expect(GstCalculator.sgst(1000, 12.0), 60.0);
      expect(GstCalculator.totalPrice(1000, 12.0), 1120.0);
    });

    test('18% slab: 1000 base → cgst=90, sgst=90, total=1180', () {
      expect(GstCalculator.cgst(1000, 18.0), 90.0);
      expect(GstCalculator.sgst(1000, 18.0), 90.0);
      expect(GstCalculator.totalPrice(1000, 18.0), 1180.0);
    });

    test('28% slab: 1000 base → cgst=140, sgst=140, total=1280', () {
      expect(GstCalculator.cgst(1000, 28.0), 140.0);
      expect(GstCalculator.sgst(1000, 28.0), 140.0);
      expect(GstCalculator.totalPrice(1000, 28.0), 1280.0);
    });

    test('18% slab: qty 3 × 500 → lineTotal=1770', () {
      expect(GstCalculator.lineTotal(500, 3, 18.0), 1770.0);
    });

    test('zero price returns zero tax', () {
      expect(GstCalculator.cgst(0, 18.0), 0.0);
      expect(GstCalculator.sgst(0, 18.0), 0.0);
      expect(GstCalculator.totalPrice(0, 18.0), 0.0);
    });

    test('fractional price: 99.99 × 18% → cgst=8.9991, sgst=8.9991', () {
      expect(GstCalculator.cgst(99.99, 18.0), moreOrLessEquals(8.9991, epsilon: 0.0001));
      expect(GstCalculator.sgst(99.99, 18.0), moreOrLessEquals(8.9991, epsilon: 0.0001));
    });
  });
}
