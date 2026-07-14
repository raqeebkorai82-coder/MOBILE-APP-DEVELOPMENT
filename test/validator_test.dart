import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app_dev_assignments/utils/validators.dart';

void main() {
  test('validates email format', () {
    expect(Validators.email('omar@example.com'), isNull);
    expect(Validators.email('bad-email'), isNotNull);
  });

  test('validates secure password requirements', () {
    expect(Validators.password('Secret@1'), isNull);
    expect(Validators.password('secret'), isNotNull);
    expect(Validators.password('Secret1'), isNotNull);
  });
}
