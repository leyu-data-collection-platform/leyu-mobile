import 'package:flutter_test/flutter_test.dart';
import 'package:leyu_mobile/core/utils/price_formatter.dart';

void main() {
  group('formatPrice', () {
    group('amounts below 10,000 (standard formatting)', () {
      test('formats zero correctly', () {
        expect(formatPrice(0), '0.00 Br.');
      });

      test('formats small amounts with two decimal places', () {
        expect(formatPrice(5), '5.00 Br.');
      });

      test('formats amounts with decimal values', () {
        expect(formatPrice(99.99), '99.99 Br.');
      });

      test('formats amounts just below 10,000', () {
        expect(formatPrice(9999), '9999.00 Br.');
      });

      test('formats amounts with single decimal precision', () {
        expect(formatPrice(100.5), '100.50 Br.');
      });
    });

    group('amounts between 10,000 and 999,999 (K formatting)', () {
      test('formats exactly 10,000 as K', () {
        expect(formatPrice(10000), '10K Br.');
      });

      test('formats amounts with remainder as K with decimals', () {
        expect(formatPrice(15500), '15.50K Br.');
      });

      test('formats exact thousands without decimals', () {
        expect(formatPrice(50000), '50K Br.');
      });

      test('formats amounts just below 1,000,000', () {
        expect(formatPrice(999000), '999K Br.');
      });
    });

    group('amounts 1,000,000 and above (M formatting)', () {
      test('formats exactly 1,000,000 as M', () {
        expect(formatPrice(1000000), '1M Br.');
      });

      test('formats amounts with remainder as M with decimals', () {
        expect(formatPrice(1500000), '1.50M Br.');
      });

      test('formats exact millions without decimals', () {
        expect(formatPrice(5000000), '5M Br.');
      });

      test('formats large amounts', () {
        expect(formatPrice(10000000), '10M Br.');
      });
    });

    group('edge cases', () {
      test('handles negative amounts below 10,000', () {
        // Negative values should still format
        final result = formatPrice(-500);
        expect(result, '-500.00 Br.');
      });

      test('handles very small decimal amounts', () {
        expect(formatPrice(0.01), '0.01 Br.');
      });

      test('handles integer input', () {
        expect(formatPrice(1000), '1000.00 Br.');
      });
    });
  });
}
