import 'package:feature_flag_audit/feature_flag_audit.dart';
import 'package:test/test.dart';

void main() {
  group('FirebaseConfig.copyWith', () {
    test('preserves existing fields when no overrides are provided', () {
      const original = FirebaseConfig(
        projectId: 'demo-project',
        serviceAccountPath: './service-account.json',
      );

      final copy = original.copyWith();

      expect(copy.projectId, 'demo-project');
      expect(copy.serviceAccountPath, './service-account.json');
    });

    test('preserves serviceAccountPath when only projectId is overridden', () {
      const original = FirebaseConfig(
        projectId: 'old-project',
        serviceAccountPath: './service-account.json',
      );

      final copy = original.copyWith(projectId: 'new-project');

      expect(copy.projectId, 'new-project');
      expect(
        copy.serviceAccountPath,
        './service-account.json',
        reason:
            'copyWith must not wipe unspecified fields; this is a regression '
            'test for a bug where copyWith returned FirebaseConfig(projectId, '
            'serviceAccountPath) without `?? this.X` fallbacks.',
      );
    });

    test('preserves projectId when only serviceAccountPath is overridden', () {
      const original = FirebaseConfig(
        projectId: 'demo-project',
        serviceAccountPath: './old.json',
      );

      final copy = original.copyWith(serviceAccountPath: './new.json');

      expect(copy.projectId, 'demo-project');
      expect(copy.serviceAccountPath, './new.json');
    });

    test('updates both fields when both overrides are provided', () {
      const original = FirebaseConfig(
        projectId: 'a',
        serviceAccountPath: './a.json',
      );

      final copy = original.copyWith(
        projectId: 'b',
        serviceAccountPath: './b.json',
      );

      expect(copy.projectId, 'b');
      expect(copy.serviceAccountPath, './b.json');
    });
  });
}
