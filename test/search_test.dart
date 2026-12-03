import 'package:flutter_test/flutter_test.dart';
import 'package:kilega/data/text_utils.dart';

void main() {
  test('normalize retire accents et apostrophes', () {
    expect(normalize('Bwâmi'), 'bwami');
    expect(normalize('U’abene'), 'uabene');
    expect(normalize('Abala-bala'), 'abala bala');
    expect(normalize('  Œuf  qui ne se casse pas '), 'oeuf qui ne se casse pas');
  });
}
