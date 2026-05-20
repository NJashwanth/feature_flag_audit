import 'package:feature_flag_audit/feature_flag_audit.dart';
import 'package:test/test.dart';

void main() {
  group('FirebaseRemoteConfigClient.extractParameterKeys', () {
    test('returns top-level parameter keys sorted', () {
      final keys = FirebaseRemoteConfigClient.extractParameterKeys(<String, dynamic>{
        'parameters': <String, dynamic>{
          'enable_dark_mode': <String, dynamic>{},
          'show_onboarding': <String, dynamic>{},
        },
      });

      expect(keys, ['enable_dark_mode', 'show_onboarding']);
    });

    test('includes keys defined inside parameterGroups', () {
      final keys = FirebaseRemoteConfigClient.extractParameterKeys(<String, dynamic>{
        'parameters': <String, dynamic>{
          'top_level_flag': <String, dynamic>{},
        },
        'parameterGroups': <String, dynamic>{
          'checkout_experiments': <String, dynamic>{
            'description': 'Flags related to the checkout flow.',
            'parameters': <String, dynamic>{
              'new_checkout_flow': <String, dynamic>{},
              'show_promo_code_field': <String, dynamic>{},
            },
          },
          'home_experiments': <String, dynamic>{
            'parameters': <String, dynamic>{
              'home_banner_text': <String, dynamic>{},
            },
          },
        },
      });

      expect(keys, [
        'home_banner_text',
        'new_checkout_flow',
        'show_promo_code_field',
        'top_level_flag',
      ]);
    });

    test('deduplicates keys present in both parameters and parameterGroups', () {
      final keys = FirebaseRemoteConfigClient.extractParameterKeys(<String, dynamic>{
        'parameters': <String, dynamic>{
          'shared_key': <String, dynamic>{},
        },
        'parameterGroups': <String, dynamic>{
          'group_a': <String, dynamic>{
            'parameters': <String, dynamic>{
              'shared_key': <String, dynamic>{},
              'group_only': <String, dynamic>{},
            },
          },
        },
      });

      expect(keys, ['group_only', 'shared_key']);
    });

    test('tolerates missing or malformed sections', () {
      expect(
        FirebaseRemoteConfigClient.extractParameterKeys(<String, dynamic>{}),
        isEmpty,
      );
      expect(
        FirebaseRemoteConfigClient.extractParameterKeys(<String, dynamic>{
          'parameters': 'not a map',
          'parameterGroups': <String, dynamic>{
            'broken_group': 'also not a map',
          },
        }),
        isEmpty,
      );
    });

    test('returned list is unmodifiable', () {
      final keys = FirebaseRemoteConfigClient.extractParameterKeys(<String, dynamic>{
        'parameters': <String, dynamic>{'k': <String, dynamic>{}},
      });
      expect(() => keys.add('mutate'), throwsUnsupportedError);
    });
  });
}
