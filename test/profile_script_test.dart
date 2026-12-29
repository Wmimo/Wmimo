import 'package:flutter_test/flutter_test.dart';
import 'package:wmimo/app/modules/profile_patch_manager.dart';

void main() {
  group('ProfilePatchManager script detection & validation', () {
    test('detectPatchType recognizes JS extensions and URLs', () {
      expect(
        ProfilePatchManager.detectPatchType(fileNameOrUrl: 'override.js'),
        ProfilePatchFileType.js,
      );
      expect(
        ProfilePatchManager.detectPatchType(fileNameOrUrl: 'override.mjs'),
        ProfilePatchFileType.js,
      );
      expect(
        ProfilePatchManager.detectPatchType(
          fileNameOrUrl: 'https://example.com/rules/script.js?token=123',
        ),
        ProfilePatchFileType.js,
      );
      expect(
        ProfilePatchManager.detectPatchType(fileNameOrUrl: 'override.yaml'),
        ProfilePatchFileType.yaml,
      );
      expect(
        ProfilePatchManager.detectPatchType(fileNameOrUrl: 'override.yml'),
        ProfilePatchFileType.yaml,
      );
    });

    test('detectPatchType recognizes inline JS main function', () {
      expect(
        ProfilePatchManager.detectPatchType(
          content: 'function main(config, profileName) { return config; }',
        ),
        ProfilePatchFileType.js,
      );
      expect(
        ProfilePatchManager.detectPatchType(
          content: 'const main = (config) => config;',
        ),
        ProfilePatchFileType.js,
      );
      expect(
        ProfilePatchManager.detectPatchType(
          content: 'rules:\n  - MATCH,DIRECT\n',
        ),
        ProfilePatchFileType.yaml,
      );
    });

    test('defaultJsScriptTemplate passes JS patch validation', () {
      expect(
        ProfilePatchManager.validatePatchContent(
          ProfilePatchFileType.js,
          ProfilePatchManager.defaultJsScriptTemplate,
        ),
        isNull,
      );
    });

    test('validatePatchContent rejects empty or missing main JS script', () {
      expect(
        ProfilePatchManager.validatePatchContent(ProfilePatchFileType.js, ''),
        isNotNull,
      );
      expect(
        ProfilePatchManager.validatePatchContent(
          ProfilePatchFileType.js,
          'const x = 1;',
        ),
        isNotNull,
      );
    });
  });

  group('ProfilePatchConfig enabled_global_scripts serialization', () {
    test('round-trips enabled_global_scripts', () {
      final config = ProfilePatchConfig();
      config.enabledGlobalScripts.addAll(['a.js', 'b.js']);

      final json = config.toJson();
      expect(json['enabled_global_scripts'], containsAll(['a.js', 'b.js']));

      final restored = ProfilePatchConfig();
      restored.fromJson(json);
      expect(restored.enabledGlobalScripts, {'a.js', 'b.js'});
    });

    test('loads legacy JSON without enabled_global_scripts', () {
      final config = ProfilePatchConfig();
      config.fromJson({
        'current_id': 'profile_patch_buildin_overwrite',
        'profile_patchs': [],
      });
      expect(config.enabledGlobalScripts, isEmpty);
    });
  });
}
