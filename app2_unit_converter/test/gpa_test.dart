import 'package:flutter_test/flutter_test.dart';
import 'package:app2_unit_converter/gpa.dart';

void main() {
  test('weights grades by units', () {
    expect(calculateGpa([Course('X', 3, 'A'), Course('Y', 1, 'C')]), 4.5);
  });
  test('empty list gives zero', () {
    expect(calculateGpa([]), 0);
  });
}
