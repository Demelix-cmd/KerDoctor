import 'package:flutter_test/flutter_test.dart';

import 'package:kerdoctor/main.dart';

void main() {
  test('translation helper supports the MVP languages', () {
    expect(tr('fr', 'login_button'), isNotEmpty);
    expect(tr('wo', 'login_button'), isNotEmpty);
    expect(tr('pu', 'login_button'), isNotEmpty);
  });
}
