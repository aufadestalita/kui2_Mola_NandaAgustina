import 'package:flutter_test/flutter_test.dart';
import 'package:kuis_mola2_nanda_agustina/helper.dart';

void main() {
  test('formatSalam dengan nama normal', () {
    expect(formatSalam('Budi'), 'Halo, Budi');
  });

  test('formatSalam dengan nama kosong melempar ArgumentError', () {
    expect(() => formatSalam(''), throwsArgumentError);
  });
}