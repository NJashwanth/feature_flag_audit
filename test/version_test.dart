import 'dart:io';

import 'package:feature_flag_audit/feature_flag_audit.dart';
import 'package:test/test.dart';

void main() {
  test('packageVersion matches the version in pubspec.yaml', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    final match = RegExp(r'^version:\s*(\S+)', multiLine: true).firstMatch(pubspec);

    expect(match, isNotNull, reason: 'pubspec.yaml must declare a version.');
    expect(
      packageVersion,
      match!.group(1),
      reason: 'lib/src/version.dart must be kept in sync with pubspec.yaml '
          'so --version and --help print the released version.',
    );
  });
}
