// Basis: EDA's release content rule excludes test fixtures from installed apps.
// The fixture stays available to the test process; Flutter's generated runtime
// bundle must not ship it. UI regressions keep using the same image bytes.
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'runtime bundle excludes test fixtures while the source fixture remains',
    () async {
      expect(File('test/fixtures/synthetic.jpg').readAsBytesSync(), isNotEmpty);
      final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
      expect(
        manifest.listAssets().where(
          (path) => RegExp(
            r'(^|/)(test|tests|integration_test)/|\.(test|spec)\.(js|ts)$',
          ).hasMatch(path),
        ),
        isEmpty,
      );
    },
  );
}
