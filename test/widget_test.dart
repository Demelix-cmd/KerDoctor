import 'package:flutter_test/flutter_test.dart';

import 'package:kerdoctor/main.dart';

void main() {
  test('translation helper falls back to French', () {
    expect(tr('fr', 'login_title'), 'Connexion');
    expect(tr('unknown', 'login_title'), 'Connexion');
  });
}
